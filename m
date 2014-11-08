From: "Levi Campbell" <levicc00123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Moved hoogle from applications to haskell developer tools.
Date: Sat, 08 Nov 2014 20:55:42 +0000
Message-ID: <4899.patch.e1747bdcf879@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899/commits/e1747bdcf879020e927482caea2de886821f1a9f
X-GitHub-Login: levicc00123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hoogle/4.2.36.nix      | 28 -------------------
 .../tools/haskell/hoogle/4.2.36.nix           | 28 +++++++++++++++++++
 2 files changed, 28 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/applications/misc/hoogle/4.2.36.nix
 create mode 100644 pkgs/development/tools/haskell/hoogle/4.2.36.nix

diff --git a/pkgs/applications/misc/hoogle/4.2.36.nix b/pkgs/applications/misc/hoogle/4.2.36.nix
deleted file mode 100644
index b87c6713b440..000000000000
--- a/pkgs/applications/misc/hoogle/4.2.36.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ cabal, aeson, binary, blazeBuilder, Cabal, caseInsensitive
-, cmdargs, conduit, deepseq, filepath, haskellSrcExts, httpTypes
-, parsec, QuickCheck, random, resourcet, safe, shake, tagsoup
-, temporary, text, time, transformers, uniplate, vector
-, vectorAlgorithms, wai, warp
-}:
-
-cabal.mkDerivation (self: {
-  pname = "hoogle";
-  version = "4.2.36";
-  sha256 = "1h65pl0jfki2pcrywak9mh3hfi3wziffhb2q0xp6r4v01536zifv";
-  isLibrary = true;
-  isExecutable = true;
-  buildDepends = [
-    aeson binary blazeBuilder Cabal caseInsensitive cmdargs conduit
-    deepseq filepath haskellSrcExts httpTypes parsec QuickCheck random
-    resourcet safe shake tagsoup text time transformers uniplate vector
-    vectorAlgorithms wai warp
-  ];
-  testDepends = [ filepath temporary ];
-  testTarget = "--test-option=--no-net";
-  meta = {
-    homepage = "http://www.haskell.org/hoogle/";
-    description = "Haskell API Search";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/hoogle/4.2.36.nix b/pkgs/development/tools/haskell/hoogle/4.2.36.nix
new file mode 100644
index 000000000000..b87c6713b440
--- /dev/null
+++ b/pkgs/development/tools/haskell/hoogle/4.2.36.nix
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
