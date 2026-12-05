# The Homebrew formula for the weavon/homebrew-tap repository.
# packaging/update_manifests.py writes the version and the SHA-256 values of a release.
class Weavon < Formula
  desc "Convert documents between formats, compatible with Pandoc 3.13"
  homepage "https://weavon.org/"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/weavon/weavon/releases/download/v0.2.0/weavon-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "76cddc936ee2322db24deaa939bdbf3ec38a56aa266f95455fce0292e1be6b4c"
    end
    on_intel do
      url "https://github.com/weavon/weavon/releases/download/v0.2.0/weavon-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "b20368fffa264899e3265f9a6f9dfc7d9dc4c65163230378cae9bc6c6792ef15"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/weavon/weavon/releases/download/v0.2.0/weavon-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "613b1b8a7992b65f7f7a20b5b8b7941c64ff2b966b2b48316448af195fd84a5f"
    end
    on_intel do
      url "https://github.com/weavon/weavon/releases/download/v0.2.0/weavon-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d85443c36619bb7328804484096a510e4b1aa67053511a62127d46492289590"
    end
  end

  def install
    bin.install "weavon"
    generate_completions_from_executable(bin/"weavon", "completions")
    doc.install "README.md", "THIRD_PARTY_NOTICES.md", "THIRD_PARTY_LICENSES.html", "third_party"
  end

  def caveats
    <<~EOS
      Weavon runs in Pandoc 3.13 mode when you start it with the name pandoc.
      Make a pandoc command with this line.
        ln -s "#{opt_bin}/weavon" "$HOME/.local/bin/pandoc"
    EOS
  end

  test do
    assert_match "weavon #{version}", shell_output("#{bin}/weavon --version")
    (testpath/"hello.md").write "# Hello\n\nSome *text*.\n"
    system bin/"weavon", "hello.md", "-o", "hello.html"
    html = (testpath/"hello.html").read
    assert_match '<h1 id="hello">Hello</h1>', html
    assert_match "<em>text</em>", html
  end
end
