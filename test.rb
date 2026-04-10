# README:
# The value method should return the value which was declared in its class or subclass.

# require 'rspec'

class Base
  @@new_value = {}
  def self.configure_value_to(value)
    # your solution here
    # @new_value = value
    @@new_value[self.name] = value
  end

  def self.new_value
    @@new_value[self.name] || superclass.new_value
    # @new_value || (superclass.respond_to?(:new_value) ? superclass.new_value : nil)
  end

  def value
    self.class.new_value
    # your solution here
  end
end


class One < Base
  configure_value_to 42
end

class Two < Base
  configure_value_to 43
end

class ExtendedOne < One
end

class EvenMoreExtendedOne < ExtendedOne
end


RSpec.describe Base do
  it "checks One's value to be 42" do
    expect(One.new.value).to eq(42)
  end

  it "checks Two's value to be 43" do
    expect(Two.new.value).to eq(43)
  end

  it "checks the ExtendedOne's value to be 42" do
    expect(ExtendedOne.new.value).to eq(42)
  end

  it "checks the EvenMoreExtendedOne's value to be 42" do
    expect(EvenMoreExtendedOne.new.value).to eq(42)
  end
end