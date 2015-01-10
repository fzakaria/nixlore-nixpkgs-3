From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] root: fix build by upstream patch
Date: Sat, 10 Jan 2015 15:13:37 +0000
Message-ID: <5690.patch.f7ad0d2e1969@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/f7ad0d2e19694f5fb8334b48c29c83b5c29b4e45
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also refactor the expression a little.

(cherry picked from commit 7ce485ff0fe8f7347db0609d82532bd7dc839c8a)
---
 pkgs/applications/science/misc/root/cmake.patch |  4 ++--
 pkgs/applications/science/misc/root/default.nix | 14 +++++++++++---
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/misc/root/cmake.patch b/pkgs/applications/science/misc/root/cmake.patch
index b6efd7444fe9..6d2d4cdc70d8 100644
--- a/pkgs/applications/science/misc/root/cmake.patch
+++ b/pkgs/applications/science/misc/root/cmake.patch
@@ -1,5 +1,5 @@
---- cmake/modules/RootBuildOptions.cmake	1969-12-31 20:30:01.000000000 -0330
-+++ cmake/modules/RootBuildOptions.cmake	2014-01-10 14:09:29.424937408 -0330
+--- a/cmake/modules/RootBuildOptions.cmake	1969-12-31 20:30:01.000000000 -0330
++++ b/cmake/modules/RootBuildOptions.cmake	2014-01-10 14:09:29.424937408 -0330
 @@ -149,7 +149,7 @@
  
  #---General Build options----------------------------------------------------------------------
diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 1227e76ac0c5..57d9fc40ab50 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl, cmake, mesa, libX11, gfortran, libXpm, libXft, libXext, zlib }:
+{ stdenv, fetchurl, fetchpatch, cmake, mesa, gfortran
+, libX11,libXpm, libXft, libXext, zlib }:
 
 stdenv.mkDerivation rec {
   name = "root-${version}";
@@ -14,8 +15,15 @@ stdenv.mkDerivation rec {
   # CMAKE_INSTALL_RPATH_USE_LINK_PATH is set to FALSE in
   # <rootsrc>/cmake/modules/RootBuildOptions.cmake.
   # This patch sets it to TRUE.
-  patches = [ ./cmake.patch ];
-  patchFlags = "-p0";
+  patches = [
+    ./cmake.patch
+    (fetchpatch {
+      name = "fix-tm_t-member.diff";
+      url = "https://github.com/root-mirror/root/commit/"
+        + "08b08412bafc24fa635b0fdb832097a3aa2fa1d2.diff";
+      sha256 = "0apbp51pk8471gl06agx3i88dn76p6gpkgf1ssfhcyam0bjl8907";
+    })
+  ];
 
   enableParallelBuilding = true;
 
