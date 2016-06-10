From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix `gd` build on Darwin
Date: Fri, 10 Jun 2016 11:49:30 +0000
Message-ID: <16119.patch.5f50aa4b8919@nixpkgs.nixlore.dev>
In-Reply-To: <16119@nixpkgs.nixlore.dev>
References: <16119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16119/commits/5f50aa4b89195725e357a89d289dd63f349d6215
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libgd/libgd#214
---
 pkgs/development/libraries/gd/default.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index 7f7e000d16ea..c62c26a1d102 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchurl
+{ stdenv
+, fetchFromGitHub
 , pkgconfig
 , zlib
 , libpng
@@ -8,18 +9,26 @@
 , libXpm ? null
 , fontconfig
 , freetype
+, autoreconfHook
+, perl
 }:
 
 stdenv.mkDerivation rec {
   name = "gd-${version}";
-  version = "2.2.1";
+  version = "2016-06-10";
 
-  src = fetchurl {
-    url = "https://github.com/libgd/libgd/releases/download/${name}/libgd-${version}.tar.xz";
-    sha256 = "0xmrqka1ggqgml84xbmkw1y0r0lg7qn657v5b1my8pry92p651vh";
+  # TODO: Remove this and use normal release when
+  # next version is released (> 2.2.1).
+  # This is required for below issue: 
+  #   https://github.com/libgd/libgd/issues/214
+  src = fetchFromGitHub {
+      owner = "libgd";
+      repo = "libgd";
+      rev = "502e4cd873c3b37b307b9f450ef827d40916c3d6";
+      sha256 = "14yihsas81r0bh1y4gcxiad4s22w8npr84hp56b7b2a9qazb4d9p";
   };
-
-  nativeBuildInputs = [ pkgconfig ];
+ 
+  nativeBuildInputs = [ pkgconfig autoreconfHook perl ];
   buildInputs = [ zlib fontconfig freetype ];
   propagatedBuildInputs = [ libpng libjpeg libwebp libtiff libXpm ];
 
