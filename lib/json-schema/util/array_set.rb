# This is a hack that I don't want to ever use anywhere else or repeat EVER, but we need enums to be
# an Array to pass schema validation. But we also want fast lookup!

class ArraySet < Array
  def include?(obj)
    unless defined? @values
      @values = Set.new
      each { |x| @values << normalize_numbers(x) }
    end
    @values.include?(normalize_numbers(obj))
  end

  private

  # Numbers are compared by value (1 and 1.0 are the same JSON number), also inside arrays and objects.
  def normalize_numbers(value)
    case value
    when Numeric then value.to_f
    when Array then value.map { |x| normalize_numbers(x) }
    when Hash then value.transform_values { |x| normalize_numbers(x) }
    else value
    end
  end
end
