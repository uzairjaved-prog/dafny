// NONUNIFORM: JavaScript-specific regression for issue #6653
// The payload exceeds typical pipe buffers, and the trailing marker detects truncated stdout.
// RUN: %run --no-verify --target js "%s" > "%t"
// RUN: python -c "import pathlib,sys; output=pathlib.Path(sys.argv[1]).read_text(encoding='utf-8'); expected=''.join('x' for _ in range(70000)) + chr(10) + 'END-MARKER' + chr(10); assert output.endswith(expected), 'missing or truncated output after the large write'" "%t"

method Main() {
  print seq(70000, _ => 'x');
  print "\nEND-MARKER\n";
}
