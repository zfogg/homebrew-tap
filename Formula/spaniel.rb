class Spaniel < Formula
  desc "Local OpenTelemetry collector and viewer"
  homepage "https://github.com/zfogg/spaniel"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/zfogg/spaniel/releases/download/v0.3.2/spaniel_0.3.2_darwin_arm64.tar.gz"
      sha256 "d29e7c5a0c6840eae695b3bae09ae5e8b010454aff33a36aaeb0a5b3a1a88a48"
    end
    on_intel do
      url "https://github.com/zfogg/spaniel/releases/download/v0.3.2/spaniel_0.3.2_darwin_amd64.tar.gz"
      sha256 "24dcb8f6552dcf54707f17f728835621cfb16df22d1dc76975616fe30b0cf170"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zfogg/spaniel/releases/download/v0.3.2/spaniel_0.3.2_linux_arm64.tar.gz"
      sha256 "494a179c2eca0799e3ee58558bafad9ab4c0bcf2af1071c57aab7d17f9c1fa25"
    end
    on_intel do
      url "https://github.com/zfogg/spaniel/releases/download/v0.3.2/spaniel_0.3.2_linux_amd64.tar.gz"
      sha256 "7503afd163ce8ddb2a06eaf5dccf4864a960b240d018f413c9d3cecc2704c5ce"
    end
  end

  def install
    bin.install "spaniel"
  end

  test do
    assert_match "spaniel", shell_output("#{bin}/spaniel --version")
  end
end
