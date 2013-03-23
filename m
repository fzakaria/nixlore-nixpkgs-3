From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] Revert "openjpeg: major update": not good yet (mupdf)
Date: Sat, 23 Mar 2013 20:03:21 +0000
Message-ID: <404.patch.b874124d85f2@nixpkgs.nixlore.dev>
In-Reply-To: <404@nixpkgs.nixlore.dev>
References: <404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404/commits/b874124d85f2562023eaf5e83f836a19ee482d62
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b2a07ce1894ac8180cfe214ff65ac5ead328c065.
---
 pkgs/development/libraries/openjpeg/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/openjpeg/default.nix b/pkgs/development/libraries/openjpeg/default.nix
index 4885c31a61de..6024456652c6 100644
--- a/pkgs/development/libraries/openjpeg/default.nix
+++ b/pkgs/development/libraries/openjpeg/default.nix
@@ -1,17 +1,13 @@
-{ stdenv, fetchurl, cmake, libpng, libtiff, lcms2 }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
-  name = "openjpeg-2.0.0";
+  name = "openjpeg-1.5.1";
 
   src = fetchurl {
     url = "http://openjpeg.googlecode.com/files/${name}.tar.gz";
-    sha256 = "1n05yrmscpgksrh2kfh12h18l0lw9j03mgmvwcg3hm8m0lwgak9k";
+    sha256 = "13dbyf3jwr4h2dn1k11zph3jgx17z7d66xmi640mbsf8l6bk1yvc";
   };
 
-  configurePhase = "cmake";
-
-  buildInputs = [ cmake libpng libtiff lcms2 ];
-
   meta = {
     homepage = http://www.openjpeg.org/;
     description = "Open-source JPEG 2000 codec written in C language";
