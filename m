From: "Hans-Harro Horn" <h.h.horn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] ccnet: 5.0.7 -> 5.1.2
Date: Wed, 01 Jun 2016 15:06:53 +0000
Message-ID: <15900.patch.c7ea02147924@nixpkgs.nixlore.dev>
In-Reply-To: <15900@nixpkgs.nixlore.dev>
References: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900/commits/c7ea02147924760050782ea410bc10a5ed893494
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use server release tag, clients build fine
- fix license to gpl2
- use patchShebangs instead of sed
---
 pkgs/tools/networking/ccnet/default.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/networking/ccnet/default.nix b/pkgs/tools/networking/ccnet/default.nix
index d7aaa0f77fc7..a043eb5b6fdb 100644
--- a/pkgs/tools/networking/ccnet/default.nix
+++ b/pkgs/tools/networking/ccnet/default.nix
@@ -2,25 +2,24 @@
 
 stdenv.mkDerivation rec
 {
-  version = "5.0.7";
-  seafileVersion = "5.0.7";
+  version = "5.1.2";
   name = "ccnet-${version}";
 
   src = fetchurl
   {
-    url = "https://github.com/haiwen/ccnet/archive/v${version}.tar.gz";
-    sha256 = "1e1c670a85619b174328a15925a050c7a8b323fecd13434992332f5c15e05de1";
+    url = "https://github.com/haiwen/ccnet/archive/v${version}-server.tar.gz";
+    sha256 = "1b8azfdxg1dvv3x8cl0skbm1g1kz89zm0dlja4xd1b135q094bbj";
   };
 
-  buildInputs = [ which automake autoconf pkgconfig libtool vala  python ];
+  buildInputs = [ which automake autoconf pkgconfig libtool vala python ];
   propagatedBuildInputs = [ libsearpc libzdb libuuid libevent sqlite openssl ];
 
   preConfigure = ''
-  sed -ie 's|/bin/bash|/bin/sh|g' ./autogen.sh
-  ./autogen.sh
+    patchShebangs ./autogen.sh
+    ./autogen.sh
   '';
 
-  configureFlags = "--enable-server";
+  configureFlags = "--enable-server --disable-compile-demo";
 
   buildPhase = "make -j1";
 
@@ -28,7 +27,7 @@ stdenv.mkDerivation rec
   {
     homepage = https://github.com/haiwen/ccnet;
     description = "A framework for writing networked applications in C";
-    license = stdenv.lib.licenses.gpl3Plus;
+    license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.calrama ];
   };
