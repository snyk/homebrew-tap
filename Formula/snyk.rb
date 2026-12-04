class Snyk < Formula
  desc "Find & fix known vulnerabilities in open-source dependencies"
  homepage "https://github.com/snyk/snyk"
  version "1.1309.1"

  if OS.mac? && Hardware::CPU.intel?
    url "https://downloads.snyk.io/cli/v1.1309.1/snyk-macos?utm_source=HOMEBREW"
    sha256 "1e9c42628e6976c635d7b972ed38522f795dcf6f020db8962978d9e6f653af89"
    def install
      bin.install ("snyk-macos") => "snyk"
    end
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://downloads.snyk.io/cli/v1.1309.1/snyk-macos-arm64?utm_source=HOMEBREW"
    sha256 "03feb7b157a1ed52703a2e58863c7f101055de8dfcbe839c4b5c6b5dcefae527"
    def install
      bin.install ("snyk-macos-arm64") => "snyk"
    end
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://downloads.snyk.io/cli/v1.1309.1/snyk-linux?utm_source=HOMEBREW"
    sha256 "728976a87371c5c631bd51a2d6f7d8dfcdcb59033cb020894c2ea85acb498d15"
    def install
      bin.install ("snyk-linux") => "snyk"
    end
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://downloads.snyk.io/cli/v1.1309.1/snyk-linux-arm64?utm_source=HOMEBREW"
    sha256 "f24207b461e084421101b2dab14911dae81c1f4436f726f5f244c8da7df02cf0"
    def install
      bin.install ("snyk-linux-arm64") => "snyk"
    end
  end

  test do
    assert_match("Authentication failed.", shell_output("#{bin}/snyk auth homebrew-test", 2))
  end
end
