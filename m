From: "pixel" <edwardoliverthomas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torcs: 1.3.10 -> 1.3.11
Date: Sat, 26 Dec 2026 16:39:36 +0000
Message-ID: <607694.patch.5152d4e6b185@nixpkgs.nixlore.dev>
In-Reply-To: <607694@nixpkgs.nixlore.dev>
References: <607694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607694/commits/5152d4e6b1854c563f38c77c8593f6296d7b0293
X-GitHub-Login: pixel-87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torcs-without-data/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/torcs-without-data/package.nix b/pkgs/by-name/to/torcs-without-data/package.nix
index aa0249aad0e7..71d4d8474302 100644
--- a/pkgs/by-name/to/torcs-without-data/package.nix
+++ b/pkgs/by-name/to/torcs-without-data/package.nix
@@ -20,16 +20,17 @@
   libxxf86vm,
   libvorbis,
   libpng,
+  sdl3,
   zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "torcs-without-data";
-  version = "1.3.10";
+  version = "1.3.11";
 
   src = fetchurl {
     url = "mirror://sourceforge/torcs/all-in-one/${finalAttrs.version}/torcs-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-odQQNf5ip+jbAZHxNhXnymiUVEn4v2ohYdF6/y/+iis=";
+    sha256 = "sha256-sQTrJ4ux0S9rXraf8f5kmVnsNgib6dAnc5jZee2fx+g=";
   };
 
   patches = [
@@ -46,6 +47,11 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i -e s,/bin/bash,`type -P bash`, src/linux/torcs.in
   '';
 
+  # GCC 16 defaults to C++20, which breaks autoconf's C++11 probe and causes
+  # configure to force -std=gnu++11; TORCS 1.3.11 requires at least C++14
+  # (aggregate initialization with default member initializers).
+  env.CXXFLAGS = "-std=gnu++17";
+
   buildInputs = [
     libGLU
     libglut
@@ -63,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrender
     libxxf86vm
     libpng
+    sdl3
     zlib
     libvorbis
   ];
