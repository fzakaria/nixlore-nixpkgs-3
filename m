From: "Dmitry Kalinkin" <dkalinkin@bnl.gov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root: 6.04.16 -> 6.04.18
Date: Tue, 26 Jul 2016 01:28:13 +0000
Message-ID: <17265.patch.9a0de50abe42@nixpkgs.nixlore.dev>
In-Reply-To: <17265@nixpkgs.nixlore.dev>
References: <17265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17265/commits/9a0de50abe422cf8fd00921c738aeccfda86ed5a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

root: compile against external gsl

Revert "Revert "root: enable parallel building""

This reverts commit ee1a10ee6b4b0a1a22e3e0dbbcf96a2d667d0685.

ROOT has no problems with parallel build. The problems that caused the
original commit were not related to parallel building.
---
 pkgs/applications/science/misc/root/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 0ccfbb1e557e..855766cace7c 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -1,16 +1,23 @@
 { stdenv, fetchurl, fetchpatch, cmake, pkgconfig, python
-, libX11, libXpm, libXft, libXext, zlib, lzma }:
+, libX11, libXpm, libXft, libXext, zlib, lzma, gsl }:
 
 stdenv.mkDerivation rec {
   name = "root-${version}";
-  version = "6.04.16";
+  version = "6.04.18";
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    sha256 = "0f58dg83aqhggkxmimsfkd1qyni2vhmykq4qa89cz6jr9p73i1vm";
+    sha256 = "00f3v3l8nimfkcxpn9qpyh3h23na0mi4wkds2y5gwqh8wh3jryq9";
   };
 
-  buildInputs = [ cmake pkgconfig python libX11 libXpm libXft libXext zlib lzma ];
+  buildInputs = [ cmake pkgconfig python libX11 libXpm libXft libXext zlib lzma gsl ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/root-mirror/root/commit/ee9964210c56e7c1868618a4434c5340fef38fe4.patch";
+      sha256 = "186i7ni75yvjydy6lpmaplqxfb5z2019bgpbhff1n6zn2qlrff2r";
+    })
+  ];
 
   preConfigure = ''
     patchShebangs build/unix/
@@ -23,6 +30,8 @@ stdenv.mkDerivation rec {
   ]
   ++ stdenv.lib.optional (stdenv.cc.libc != null) "-DC_INCLUDE_DIRS=${stdenv.cc.libc}/include";
 
+  enableParallelBuilding = true;
+
   meta = {
     homepage = "https://root.cern.ch/";
     description = "A data analysis framework";
