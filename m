From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add Haskell package: pointfree
Date: Wed, 13 Aug 2014 22:45:41 +0000
Message-ID: <3577.patch.8b8a0446c672@nixpkgs.nixlore.dev>
In-Reply-To: <3577@nixpkgs.nixlore.dev>
References: <3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3577/commits/8b8a0446c6720761a5c5c83c0ec76f80b3e5d9ef
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/pointfree/default.nix     | 17 -----------------
 .../tools/haskell/pointfree/default.nix         | 17 +++++++++++++++++
 pkgs/top-level/haskell-packages.nix             |  4 ++--
 3 files changed, 19 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/development/libraries/haskell/pointfree/default.nix
 create mode 100644 pkgs/development/tools/haskell/pointfree/default.nix

diff --git a/pkgs/development/libraries/haskell/pointfree/default.nix b/pkgs/development/libraries/haskell/pointfree/default.nix
deleted file mode 100644
index 6e87b4fa6242..000000000000
--- a/pkgs/development/libraries/haskell/pointfree/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ cabal, haskellSrcExts, HUnit, QuickCheck, transformers }:
-
-cabal.mkDerivation (self: {
-  pname = "pointfree";
-  version = "1.0.4.7";
-  sha256 = "0jwql0ka01cr53ayjc4dpaci11i7r1y3b9gcbh3rlamb1mnfcqvl";
-  isLibrary = false;
-  isExecutable = true;
-  jailbreak = true;
-  buildDepends = [ haskellSrcExts transformers ];
-  testDepends = [ haskellSrcExts HUnit QuickCheck transformers ];
-  meta = {
-    description = "Tool for refactoring expressions into pointfree form";
-    license = "unknown";
-    platforms = self.ghc.meta.platforms;
-  };
-})
diff --git a/pkgs/development/tools/haskell/pointfree/default.nix b/pkgs/development/tools/haskell/pointfree/default.nix
new file mode 100644
index 000000000000..6e87b4fa6242
--- /dev/null
+++ b/pkgs/development/tools/haskell/pointfree/default.nix
@@ -0,0 +1,17 @@
+{ cabal, haskellSrcExts, HUnit, QuickCheck, transformers }:
+
+cabal.mkDerivation (self: {
+  pname = "pointfree";
+  version = "1.0.4.7";
+  sha256 = "0jwql0ka01cr53ayjc4dpaci11i7r1y3b9gcbh3rlamb1mnfcqvl";
+  isLibrary = false;
+  isExecutable = true;
+  jailbreak = true;
+  buildDepends = [ haskellSrcExts transformers ];
+  testDepends = [ haskellSrcExts HUnit QuickCheck transformers ];
+  meta = {
+    description = "Tool for refactoring expressions into pointfree form";
+    license = "unknown";
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 9112b1991b15..87e866ba0d80 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1848,8 +1848,6 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   pointedlist = callPackage ../development/libraries/haskell/pointedlist {};
 
-  pointfree = callPackage ../development/libraries/haskell/pointfree {};
-
   poolConduit = callPackage ../development/libraries/haskell/pool-conduit {};
 
   pop3client = callPackage ../development/libraries/haskell/pop3-client {};
@@ -2879,6 +2877,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   hslogger = callPackage ../development/tools/haskell/hslogger {};
 
+  pointfree = callPackage ../development/tools/haskell/pointfree {};
+
   ShellCheck = callPackage ../development/tools/misc/ShellCheck { };
 
   SourceGraph = callPackage ../development/tools/haskell/SourceGraph {};
