cask "refocus" do
  version "0.1.0"
  sha256 "8b9ae0c8f178a8533d9cf03c64b71029e1062229db66d1e19474ced8d9f2f3bc"

  url "https://github.com/triffski/refocus-scarlett-mixer/releases/download/v#{version}/ReFocus-#{version}.zip"
  name "ReFocus"
  desc "Mixer for Focusrite Scarlett 1st Gen audio interfaces"
  homepage "https://github.com/triffski/refocus-scarlett-mixer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "ReFocus.app"

  zap trash: [
    "~/Library/Application Support/ReFocus",
    "~/Library/Preferences/co.triff.refocus.plist",
  ]
end
