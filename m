From: "Levi Campbell" <levicc00123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Added Hoogle, an API search tool for Haskell.
Date: Sat, 08 Nov 2014 20:55:41 +0000
Message-ID: <4899.patch.8516f521ca87@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899/commits/8516f521ca87f50ad20fcc99011bfa7eba284b43
X-GitHub-Login: levicc00123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hoogle/4.2.36.nix | 28 ++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/misc/hoogle/4.2.36.nix

diff --git a/pkgs/applications/misc/hoogle/4.2.36.nix b/pkgs/applications/misc/hoogle/4.2.36.nix
new file mode 100644
index 000000000000..b87c6713b440
--- /dev/null
+++ b/pkgs/applications/misc/hoogle/4.2.36.nix
@@ -0,0 +1,28 @@
+{ cabal, aeson, binary, blazeBuilder, Cabal, caseInsensitive
+, cmdargs, conduit, deepseq, filepath, haskellSrcExts, httpTypes
+, parsec, QuickCheck, random, resourcet, safe, shake, tagsoup
+, temporary, text, time, transformers, uniplate, vector
+, vectorAlgorithms, wai, warp
+}:
+
+cabal.mkDerivation (self: {
+  pname = "hoogle";
+  version = "4.2.36";
+  sha256 = "1h65pl0jfki2pcrywak9mh3hfi3wziffhb2q0xp6r4v01536zifv";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [
+    aeson binary blazeBuilder Cabal caseInsensitive cmdargs conduit
+    deepseq filepath haskellSrcExts httpTypes parsec QuickCheck random
+    resourcet safe shake tagsoup text time transformers uniplate vector
+    vectorAlgorithms wai warp
+  ];
+  testDepends = [ filepath temporary ];
+  testTarget = "--test-option=--no-net";
+  meta = {
+    homepage = "http://www.haskell.org/hoogle/";
+    description = "Haskell API Search";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
