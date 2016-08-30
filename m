From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] Revert "gd: major+security update 2.0.35 -> 2.2.2"
Date: Tue, 30 Aug 2016 03:03:15 +0000
Message-ID: <18105.patch.8e327a08e4a6@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/8e327a08e4a638012c6c2fc34b7aeedc3c9716dc
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f48d21551b08f57a4c5ef3ba0ed7439a3f96b574.
I give up this way; I will try to apply patches instead.
---
 pkgs/development/libraries/gd/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index 459bd9a012ab..7c3c53626b5d 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -1,14 +1,13 @@
 {stdenv, fetchurl, zlib, libpng, freetype, libjpeg, fontconfig}:
 
-stdenv.mkDerivation rec {
-  name = "gd-${version}";
-  version = "2.2.2";
-
+stdenv.mkDerivation {
+  name = "gd-2.0.35";
+  
   src = fetchurl {
-    url = "https://github.com/libgd/libgd/releases/download/${name}/libgd-${version}.tar.xz";
-    sha256 = "1311g5mva2xlzqv3rjqjc4jjkn5lzls4skvr395h633zw1n7b7s8";
+    url = http://www.libgd.org/releases/gd-2.0.35.tar.bz2;
+    sha256 = "1y80lcmb8qbzf0a28841zxhq9ndfapmh2fsrqfd9lalxfj8288mz";
   };
-
+  
   buildInputs = [zlib libpng freetype];
 
   propagatedBuildInputs = [libjpeg fontconfig]; # urgh
