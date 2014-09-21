From: "Callum Rogers" <callumr@palantir.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use camel case for haskell package names
Date: Sun, 21 Sep 2014 21:47:51 +0000
Message-ID: <4198.patch.438241d1367f@nixpkgs.nixlore.dev>
In-Reply-To: <4198@nixpkgs.nixlore.dev>
References: <4198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4198/commits/438241d1367f6877fe0d1b6556fafe86720202b5
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell/compdata-param/default.nix         | 18 ------------------
 .../haskell/compdataParam/default.nix          | 18 ++++++++++++++++++
 pkgs/top-level/haskell-packages.nix            |  2 +-
 3 files changed, 19 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/libraries/haskell/compdata-param/default.nix
 create mode 100644 pkgs/development/libraries/haskell/compdataParam/default.nix

diff --git a/pkgs/development/libraries/haskell/compdata-param/default.nix b/pkgs/development/libraries/haskell/compdata-param/default.nix
deleted file mode 100644
index af822f1ba1c2..000000000000
--- a/pkgs/development/libraries/haskell/compdata-param/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ cabal, compdata, HUnit, mtl, testFramework, testFrameworkHunit
-, transformers
-}:
-
-cabal.mkDerivation (self: {
-  pname = "compdata-param";
-  version = "0.8.0.2";
-  sha256 = "0496i1vnawl7m7ymvf5hl3kxy352rnhxy2gni4xkfz36psnnr7fs";
-  buildDepends = [ compdata mtl transformers ];
-  testDepends = [
-    compdata HUnit mtl testFramework testFrameworkHunit transformers
-  ];
-  meta = {
-    description = "Parametric Compositional Data Types";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/libraries/haskell/compdataParam/default.nix b/pkgs/development/libraries/haskell/compdataParam/default.nix
new file mode 100644
index 000000000000..7af1a3c73de0
--- /dev/null
+++ b/pkgs/development/libraries/haskell/compdataParam/default.nix
@@ -0,0 +1,18 @@
+{ cabal, compdata, HUnit, mtl, testFramework, testFrameworkHunit
+, transformers
+}:
+
+cabal.mkDerivation (self: {
+  pname = "compdataParam";
+  version = "0.8.0.2";
+  sha256 = "0496i1vnawl7m7ymvf5hl3kxy352rnhxy2gni4xkfz36psnnr7fs";
+  buildDepends = [ compdata mtl transformers ];
+  testDepends = [
+    compdata HUnit mtl testFramework testFrameworkHunit transformers
+  ];
+  meta = {
+    description = "Parametric Compositional Data Types";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 917388de479e..7ff200a93329 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -467,7 +467,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
                then callPackage ../development/libraries/haskell/compdata {}
                else null;
 
-  compdata-param = callPackage ../development/libraries/haskell/compdata-param {};
+  compdataParam = callPackage ../development/libraries/haskell/compdataParam {};
 
   composition = callPackage ../development/libraries/haskell/composition {};
 
