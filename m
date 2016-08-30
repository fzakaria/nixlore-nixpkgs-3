From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] gd: major+security update 2.0.35 -> 2.2.2
Date: Tue, 30 Aug 2016 03:03:13 +0000
Message-ID: <18105.patch.f48d21551b08@nixpkgs.nixlore.dev>
In-Reply-To: <18105@nixpkgs.nixlore.dev>
References: <18105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18105/commits/f48d21551b08f57a4c5ef3ba0ed7439a3f96b574
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2015-8874 and CVE-2016-5767 in 2.2.1 -> 2.2.2
Hopefully any breakages will be build-time only.
---
 pkgs/development/libraries/gd/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
index 7c3c53626b5d..459bd9a012ab 100644
--- a/pkgs/development/libraries/gd/default.nix
+++ b/pkgs/development/libraries/gd/default.nix
@@ -1,13 +1,14 @@
 {stdenv, fetchurl, zlib, libpng, freetype, libjpeg, fontconfig}:
 
-stdenv.mkDerivation {
-  name = "gd-2.0.35";
-  
+stdenv.mkDerivation rec {
+  name = "gd-${version}";
+  version = "2.2.2";
+
   src = fetchurl {
-    url = http://www.libgd.org/releases/gd-2.0.35.tar.bz2;
-    sha256 = "1y80lcmb8qbzf0a28841zxhq9ndfapmh2fsrqfd9lalxfj8288mz";
+    url = "https://github.com/libgd/libgd/releases/download/${name}/libgd-${version}.tar.xz";
+    sha256 = "1311g5mva2xlzqv3rjqjc4jjkn5lzls4skvr395h633zw1n7b7s8";
   };
-  
+
   buildInputs = [zlib libpng freetype];
 
   propagatedBuildInputs = [libjpeg fontconfig]; # urgh
