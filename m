From: "Bojan Nikolic" <bojan@bnikolic.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libiconv: Correct cross-building
Date: Wed, 27 Apr 2016 09:58:47 +0000
Message-ID: <15021.patch.6d845b2da4f3@nixpkgs.nixlore.dev>
In-Reply-To: <15021@nixpkgs.nixlore.dev>
References: <15021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15021/commits/6d845b2da4f32fc195dc124180f5fafad76d4e6a
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select the crossDrv based on the target platform in all-packages.nix,
remove superfluous assert in libiconv
---
 pkgs/development/libraries/libiconv/default.nix |  1 -
 pkgs/top-level/all-packages.nix                 | 13 ++++++-------
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index f5818c3bf4c9..71c5fdc1432a 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -1,6 +1,5 @@
 { fetchurl, stdenv, lib }:
 
-assert (!stdenv.isLinux);
 
 stdenv.mkDerivation rec {
   name = "libiconv-1.14";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4008384dde47..37b0cf7b27a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7722,13 +7722,12 @@ in
   # glibc provides libiconv so systems with glibc don't need to build libiconv
   # separately, but we also provide libiconvReal, which will always be a
   # standalone libiconv, just in case you want it
-  libiconv = if crossSystem != null then
-    (if crossSystem.libc == "glibc" then libcCross
-      else if crossSystem.libc == "libSystem" then darwin.libiconv
-      else libiconvReal)
-    else if stdenv.isGlibc then stdenv.cc.libc
-    else if stdenv.isDarwin then darwin.libiconv
-    else libiconvReal;
+  libiconv = (if stdenv.isGlibc then stdenv.cc.libc
+        else if stdenv.isDarwin then darwin.libiconv
+        else libiconvReal ) // {
+	crossDrv = (if crossSystem.libc == "glibc" then libcCross.crossDrv
+      else if crossSystem.libc == "libSystem" then darwin.libiconv.crossDrv
+      else libiconvReal.crossDrv); };
 
   libiconvReal = callPackage ../development/libraries/libiconv {
     fetchurl = fetchurlBoot;
