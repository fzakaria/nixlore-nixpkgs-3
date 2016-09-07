From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] Fix the dontStrip attribute of several more packages.
Date: Wed, 07 Sep 2016 06:24:28 +0000
Message-ID: <18386.patch.642428ea4274@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/642428ea42740e88fcd2cc5a17c7b207a661fda7
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boehm-gc/default.nix  |  7 +++++--
 pkgs/development/libraries/libffi/default.nix    |  6 +++++-
 pkgs/development/libraries/readline/6.3.nix      |  8 ++++++--
 pkgs/development/tools/misc/libtool/libtool2.nix | 12 +++++-------
 test/cross_system.nix                            |  6 +++++-
 5 files changed, 26 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index b0eec4e130b6..1774d0d4ab3a 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -17,8 +17,11 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  # Don't run the native `strip' when cross-compiling.
-  dontStrip = stdenv ? cross;
+  # This is just here because it was present in previous commits and
+  # we want to avoid a meaningless mass rebuild.
+  dontStrip = false;
+
+  crossAttrs.dontStrip = true; # Don't run the native `strip' when cross-compiling.
 
   postInstall =
     ''
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index b203f6346476..3ff3cb62a06d 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -21,7 +21,11 @@ stdenv.mkDerivation rec {
 
   inherit doCheck;
 
-  dontStrip = stdenv ? cross; # Don't run the native `strip' when cross-compiling.
+  # This is just here because it was present in previous commits and
+  # we want to avoid a meaningless mass rebuild.
+  dontStrip = false;
+
+  crossAttrs.dontStrip = true; # Don't run the native `strip' when cross-compiling.
 
   # Install headers and libs in the right places.
   postFixup = ''
diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
index 80cc7e923b83..dfb8385f7572 100644
--- a/pkgs/development/libraries/readline/6.3.nix
+++ b/pkgs/development/libraries/readline/6.3.nix
@@ -28,8 +28,12 @@ stdenv.mkDerivation rec {
      in
        import ./readline-6.3-patches.nix patch);
 
-  # Don't run the native `strip' when cross-compiling.
-  dontStrip = stdenv ? cross;
+  # This is just here because it was present in previous commits and
+  # we want to avoid a meaningless mass rebuild.
+  dontStrip = false;
+
+  crossAttrs.dontStrip = true; # Don't run the native `strip' when cross-compiling.
+
   bash_cv_func_sigsetjmp = if stdenv.isCygwin then "missing" else null;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index 734e4aefa7c7..7e383bc649cc 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -21,15 +21,13 @@ stdenv.mkDerivation rec {
   # leads to the failure of a number of tests.
   doCheck = false;
 
-  # This is just here because it was here in previous commits and we
-  # want to avoid a mass-rebuild of everything that depends on libtool.
+  # This is just here because it was present in previous commits and
+  # we want to avoid a meaningless mass rebuild.
   dontStrip = false;
 
-  crossAttrs = {
-    # Don't run the native `strip' when cross-compiling.  This breaks at least
-    # with `.a' files for MinGW.
-    dontStrip = true;
-  };
+  # Don't run the native `strip' when cross-compiling.  This breaks at least
+  # with `.a' files for MinGW.
+  crossAttrs.dontStrip = true;
 
   meta = {
     description = "GNU Libtool, a generic library support script";
diff --git a/test/cross_system.nix b/test/cross_system.nix
index c63e49321f36..7e26d21d2732 100644
--- a/test/cross_system.nix
+++ b/test/cross_system.nix
@@ -21,6 +21,8 @@ rec {
     };
   };
 
+  sameBoehmgc = pkgs.boehmgc == pkgsWithCross.boehmgc;
+  sameLibffi = pkgs.libffi == pkgsWithCross.libffi;
   sameLibiconv = pkgs.libiconv == pkgsWithCross.libiconv;
   sameLibtool = pkgs.libtool == pkgsWithCross.libtool;
   sameLibxml2 = pkgs.libxml2 == pkgsWithCross.libxml2;
@@ -29,9 +31,11 @@ rec {
   sameGcc49 = pkgs.gcc49 == pkgsWithCross.gcc49;
   sameGcc48 = pkgs.gcc48 == pkgsWithCross.gcc48;
   sameGcc45 = pkgs.gcc45 == pkgsWithCross.gcc45;
+  sameGuile = pkgs.guile == pkgsWithCross.guile;
 
   # TODO: Test that *all* GCCs are the same:
   # sameGcc = sameGcc6 && sameGcc5 && sameGcc49 && sameGcc48 && sameGcc45;
 
-  testsPass = sameLibiconv && sameLibtool && sameLibxml2 && sameGcc5;
+  testsPass = sameBoehmgc && sameLibffi && sameLibiconv && sameLibtool
+    && sameLibxml2 && sameGcc5 && sameGuile;
 }
