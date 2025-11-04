id = ->(x) { x }
f  = ->(x) { x + 2 }
g  = ->(x) { x * 3 }

def compose(f, g)
  ->(x) { f.call(g.call(x)) }
end

# 恒等律の簡易テスト
def test_identity(f, g, id, x)
  return "wrong: f ∘ id != f" unless compose(f, id).call(x) == f.call(x)
  return "wrong: id ∘ g != g" unless compose(id, g).call(x) == g.call(x)
  "no problem"
end

puts test_identity(f, g, id, 3)