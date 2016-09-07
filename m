From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] libtool: Fix it so the native derivation does not depend on crossSystem.
Date: Wed, 07 Sep 2016 06:24:26 +0000
Message-ID: <18386.patch.81b011b51f2b@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/81b011b51f2b457bb7e4042c9ad0ca7e4f71ecbc
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, none of the native derivations should change when
crossSystem is specified.
---
 pkgs/development/tools/misc/libtool/libtool2.nix | 12 +++++++++---
 test/cross_system.nix                            |  3 ++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index a81255212da5..734e4aefa7c7 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -21,9 +21,15 @@ stdenv.mkDerivation rec {
   # leads to the failure of a number of tests.
   doCheck = false;
 
-  # Don't run the native `strip' when cross-compiling.  This breaks at least
-  # with `.a' files for MinGW.
-  dontStrip = stdenv ? cross;
+  # This is just here because it was here in previous commits and we
+  # want to avoid a mass-rebuild of everything that depends on libtool.
+  dontStrip = false;
+
+  crossAttrs = {
+    # Don't run the native `strip' when cross-compiling.  This breaks at least
+    # with `.a' files for MinGW.
+    dontStrip = true;
+  };
 
   meta = {
     description = "GNU Libtool, a generic library support script";
diff --git a/test/cross_system.nix b/test/cross_system.nix
index 593892f475ba..dbe94afe0ead 100644
--- a/test/cross_system.nix
+++ b/test/cross_system.nix
@@ -22,6 +22,7 @@ rec {
   };
 
   sameLibiconv = pkgs.libiconv == pkgsWithCross.libiconv;
+  sameLibtool = pkgs.libtool == pkgsWithCross.libtool;
   sameGcc6 = pkgs.gcc6 == pkgsWithCross.gcc6;
   sameGcc5 = pkgs.gcc5 == pkgsWithCross.gcc5;
   sameGcc49 = pkgs.gcc49 == pkgsWithCross.gcc49;
@@ -31,5 +32,5 @@ rec {
   # TODO: Test that *all* GCCs are the same:
   # sameGcc = sameGcc6 && sameGcc5 && sameGcc49 && sameGcc48 && sameGcc45;
 
-  testsPass = sameLibiconv && sameGcc5;
+  testsPass = sameLibiconv && sameGcc5 && sameLibtool;
 }
