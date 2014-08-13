From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Haskell package: pointful
Date: Wed, 13 Aug 2014 22:44:56 +0000
Message-ID: <3576.patch.f2e30cb9b2b1@nixpkgs.nixlore.dev>
In-Reply-To: <3576@nixpkgs.nixlore.dev>
References: <3576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3576/commits/f2e30cb9b2b15b6f66d5f14409712e66935fe649
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/pointful/default.nix       | 16 ----------------
 .../tools/haskell/pointful/default.nix           | 16 ++++++++++++++++
 pkgs/top-level/haskell-packages.nix              |  4 ++--
 3 files changed, 18 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/development/libraries/haskell/pointful/default.nix
 create mode 100644 pkgs/development/tools/haskell/pointful/default.nix

diff --git a/pkgs/development/libraries/haskell/pointful/default.nix b/pkgs/development/libraries/haskell/pointful/default.nix
deleted file mode 100644
index 6d0ed794721f..000000000000
--- a/pkgs/development/libraries/haskell/pointful/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ cabal, haskellSrc, mtl, syb }:
-
-cabal.mkDerivation (self: {
-  pname = "pointful";
-  version = "1.0.2";
-  sha256 = "00xlxgdajkbi5d6gv88wdpwm16xdryshszz5qklryi0p65mmp99p";
-  isLibrary = false;
-  isExecutable = true;
-  buildDepends = [ haskellSrc mtl syb ];
-  meta = {
-    homepage = "http://github.com/23Skidoo/pointful";
-    description = "Pointful refactoring tool";
-    license = self.stdenv.lib.licenses.bsd3;
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/pointful/default.nix b/pkgs/development/tools/haskell/pointful/default.nix
new file mode 100644
index 000000000000..6d0ed794721f
--- /dev/null
+++ b/pkgs/development/tools/haskell/pointful/default.nix
@@ -0,0 +1,16 @@
+{ cabal, haskellSrc, mtl, syb }:
+
+cabal.mkDerivation (self: {
+  pname = "pointful";
+  version = "1.0.2";
+  sha256 = "00xlxgdajkbi5d6gv88wdpwm16xdryshszz5qklryi0p65mmp99p";
+  isLibrary = false;
+  isExecutable = true;
+  buildDepends = [ haskellSrc mtl syb ];
+  meta = {
+    homepage = "http://github.com/23Skidoo/pointful";
+    description = "Pointful refactoring tool";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index b34cace342ce..27d90ecf36ac 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1848,8 +1848,6 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   pointedlist = callPackage ../development/libraries/haskell/pointedlist {};
 
-  pointful = callPackage ../development/libraries/haskell/pointful {};
-
   poolConduit = callPackage ../development/libraries/haskell/pool-conduit {};
 
   pop3client = callPackage ../development/libraries/haskell/pop3-client {};
@@ -2879,6 +2877,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   hslogger = callPackage ../development/tools/haskell/hslogger {};
 
+  pointful = callPackage ../development/tools/haskell/pointful {};
+
   ShellCheck = callPackage ../development/tools/misc/ShellCheck { };
 
   SourceGraph = callPackage ../development/tools/haskell/SourceGraph {};
