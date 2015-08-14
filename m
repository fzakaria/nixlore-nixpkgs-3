From: =?utf-8?q?Tim_J=C3=A4ger?= <jger.tm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cabal-helper: 0.3.8.0 -> 0.5.1.0
Date: Fri, 14 Aug 2015 15:18:12 +0000
Message-ID: <9251.patch.2c78f7b59730@nixpkgs.nixlore.dev>
In-Reply-To: <9251@nixpkgs.nixlore.dev>
References: <9251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9251/commits/2c78f7b597307175cd446e7e13b0cdf2347e1ae4
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/hackage-packages.nix      | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 81f096d3457a..83949123b6af 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -29550,27 +29550,27 @@ self: {
 
   "cabal-helper" = callPackage
     ({ mkDerivation, base, bytestring, Cabal, data-default, directory
-     , extra, filepath, ghc-prim, mtl, process, template-haskell
-     , temporary, transformers, unix, utf8-string
-     }:
-     mkDerivation {
-       pname = "cabal-helper";
-       version = "0.3.8.0";
-       sha256 = "1l2ign8q4kdsnypqvjl8x152lkb0s1zfn08vshirz2qf4v5wxs3n";
-       isLibrary = true;
-       isExecutable = true;
-       libraryHaskellDepends = [
-         base Cabal data-default directory filepath ghc-prim mtl process
-         transformers
-       ];
-       executableHaskellDepends = [
-         base bytestring Cabal directory filepath process template-haskell
-         temporary transformers utf8-string
-       ];
-       testHaskellDepends = [ base extra unix ];
-       description = "Simple interface to some of Cabal's configuration state used by ghc-mod";
-       license = stdenv.lib.licenses.agpl3;
-     }) {};
+    , extra, filepath, ghc-prim, mtl, process, stdenv, template-haskell
+    , temporary, transformers, unix, utf8-string
+    }:
+    mkDerivation {
+      pname = "cabal-helper";
+      version = "0.5.1.0";
+      sha256 = "0iafxymy9rr22slidg6w9bbsm62iz53phbjw4qymq9683i4p6dsn";
+      isLibrary = true;
+      isExecutable = true;
+      libraryHaskellDepends = [
+        base bytestring Cabal data-default directory filepath ghc-prim mtl
+        process template-haskell temporary transformers utf8-string
+      ];
+      executableHaskellDepends = [
+        base bytestring Cabal directory filepath process template-haskell
+        temporary transformers utf8-string
+      ];
+      testHaskellDepends = [ base extra process unix ];
+      description = "Simple interface to some of Cabal's configuration state used by ghc-mod";
+      license = stdenv.lib.licenses.agpl3;
+    }) {};
 
   "cabal-install_1_18_1_0" = callPackage
     ({ mkDerivation, array, base, bytestring, Cabal, containers
