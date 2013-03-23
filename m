From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] openjpeg: use dependencies
Date: Sat, 23 Mar 2013 20:03:23 +0000
Message-ID: <404.patch.fe0976b9a94a@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404/commits/fe0976b9a94ac63c698fbaddda924010df762720
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openjpeg/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index 6024456652c6..eabd1082a102 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, pkgconfig, libpng, libtiff, lcms2 }:
 
 stdenv.mkDerivation rec {
   name = "openjpeg-1.5.1";
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "13dbyf3jwr4h2dn1k11zph3jgx17z7d66xmi640mbsf8l6bk1yvc";
   };
 
+  buildInputs = [ pkgconfig libpng libtiff lcms2 ];
+
   meta = {
     homepage = http://www.openjpeg.org/;
     description = "Open-source JPEG 2000 codec written in C language";
