From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] milu: Fix hydra failure on darwin
Date: Tue, 10 May 2016 16:45:09 +0000
Message-ID: <15363.patch.c99944b2bf08@nixpkgs.nixlore.dev>
In-Reply-To: <15363@nixpkgs.nixlore.dev>
References: <15363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15363/commits/c99944b2bf084ca345e0c38907dfca6fd61a5771
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra build failed on darwin on compiling, complaining about gcc.
This commit disables the darwin build.
---
 pkgs/applications/misc/milu/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/milu/default.nix b/pkgs/applications/misc/milu/default.nix
index 721a101fbcec..8b7fb6787d76 100644
--- a/pkgs/applications/misc/milu/default.nix
+++ b/pkgs/applications/misc/milu/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, unzip, pkgconfig, glib, clang }:
+{ stdenv, fetchFromGitHub, unzip, pkgconfig, glib, clang, gcc }:
 
 stdenv.mkDerivation rec {
   name = "milu-nightly-${version}";
@@ -27,13 +27,14 @@ stdenv.mkDerivation rec {
      glib
      unzip
      clang
+     gcc
   ];
 
   meta = {
     description = "Higher Order Mutation Testing Tool for C and C++ programs";
     homepage = http://github.com/yuejia/Milu;
     license = stdenv.lib.licenses.bsd2;
-    platforms = stdenv.lib.platforms.unix;
+    platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.vrthra ];
   };
 }
