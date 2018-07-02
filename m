From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/69] stage: remove nixpkgsFun
Date: Mon, 02 Jul 2018 21:58:49 +0000
Message-ID: <42887.patch.18af089de752@nixpkgs.nixlore.dev>
In-Reply-To: <42887@nixpkgs.nixlore.dev>
References: <42887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42887/commits/18af089de75270523a127a76b62da32165f1f548
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also inherit forceSystem for some GNU Hurd stuff
---
 pkgs/top-level/all-packages.nix | 18 ++++++------------
 pkgs/top-level/stage.nix        |  8 +++-----
 2 files changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f8a814ebf056..9224793c8c01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5,13 +5,14 @@
  * to merges. Please use the full-text search of your editor. ;)
  * Hint: ### starts category names.
  */
-{ lib, nixpkgsFun, noSysDirs, config}:
+{ lib, noSysDirs, config}:
 self: pkgs:
 
 with pkgs;
 
 {
 
+  # Allow callPackage to fill in the pkgs argument
   inherit pkgs;
 
   # A stdenv capable of building 32-bit binaries.  On x86_64-linux,
@@ -2404,7 +2405,7 @@ with pkgs;
   fluentd = callPackage ../tools/misc/fluentd { };
 
   flvstreamer = callPackage ../tools/networking/flvstreamer { };
-  
+
   hmetis = callPackage_i686 ../applications/science/math/hmetis { };
 
   libbsd = callPackage ../development/libraries/libbsd { };
@@ -3703,7 +3704,7 @@ with pkgs;
   lzip = callPackage ../tools/compression/lzip { };
 
   luxcorerender = callPackage ../tools/graphics/luxcorerender { };
-  
+
   xz = callPackage ../tools/compression/xz { };
 
   lz4 = callPackage ../tools/compression/lz4 { };
@@ -4968,7 +4969,7 @@ with pkgs;
   securefs = callPackage ../tools/filesystems/securefs { };
 
   seexpr = callPackage ../development/compilers/seexpr { };
- 
+
   setroot = callPackage  ../tools/X11/setroot { };
 
   setserial = callPackage ../tools/system/setserial { };
@@ -5873,14 +5874,7 @@ with pkgs;
   xbursttools = callPackage ../tools/misc/xburst-tools {
     # It needs a cross compiler for mipsel to build the firmware it will
     # load into the Ben Nanonote
-    gccCross =
-      let
-        pkgsCross = nixpkgsFun {
-          # Ben Nanonote system
-          crossSystem = lib.systems.examples.ben-nanonote;
-        };
-      in
-        pkgsCross.buildPackages.gccCrossStageStatic;
+    gccCross = pkgsCross.ben-nanonote.buildPackages.gccCrossStageStatic;
   };
 
   xclip = callPackage ../tools/misc/xclip { };
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 551a4a6945be..c209b05b09c5 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -93,7 +93,7 @@ let
 
   allPackages = self: super:
     let res = import ./all-packages.nix
-      { inherit lib nixpkgsFun noSysDirs config; }
+      { inherit lib noSysDirs config; }
       res self;
     in res;
 
@@ -138,10 +138,8 @@ let
 
      # Used by wine, firefox with debugging version of Flash, ...
      pkgsi686Linux = forceSystem "i686-linux" "i386";
-
-     callPackage_i686 = if stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux"
-       then self.pkgsi686Linux.callPackage
-       else throw "callPackage_i686 not supported on system '${stdenv.system}'";
+     callPackage_i686 = self.pkgsi686Linux.callPackage;
+     inherit forceSystem;
   };
 
   # The complete chain of package set builders, applied from top to bottom.
