From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add slack-api haskell package
Date: Thu, 08 Jan 2015 18:33:02 +0000
Message-ID: <5646.patch.e7cfdfbf8d40@nixpkgs.nixlore.dev>
In-Reply-To: <5646@nixpkgs.nixlore.dev>
References: <5646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5646/commits/e7cfdfbf8d4079a06b40dd2906553efc380032e2
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/slack-api/default.nix   | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/slack-api/default.nix

diff --git a/pkgs/development/libraries/haskell/slack-api/default.nix b/pkgs/development/libraries/haskell/slack-api/default.nix
new file mode 100644
index 000000000000..d5ed545a17d4
--- /dev/null
+++ b/pkgs/development/libraries/haskell/slack-api/default.nix
@@ -0,0 +1,19 @@
+{ cabal, aeson, errors, HsOpenSSL, ioStreams, lens, lensAeson
+, monadLoops, mtl, network, opensslStreams, text, time
+, transformers, websockets, wreq
+}:
+
+cabal.mkDerivation (self: {
+  pname = "slack-api";
+  version = "0.2";
+  sha256 = "0gw6x57nnc16fm963l8z96cm4xapr4nbbmrbpx73k928a07fdq8j";
+  buildDepends = [
+    aeson errors HsOpenSSL ioStreams lens lensAeson monadLoops mtl
+    network opensslStreams text time transformers websockets wreq
+  ];
+  meta = {
+    description = "Bindings to the Slack RTM API";
+    license = self.stdenv.lib.licenses.mit;
+    platforms = self.ghc.meta.platforms;
+  };
+})
