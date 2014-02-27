From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pycangjie: Update to 1.1
Date: Thu, 27 Feb 2014 16:32:44 +0000
Message-ID: <1847.patch.91eda796ea82@nixpkgs.nixlore.dev>
In-Reply-To: <1847@nixpkgs.nixlore.dev>
References: <1847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1847/commits/91eda796ea82e9f82bbe64bb6617c5d77c026c1a
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycangjie/default.nix         | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pycangjie/default.nix b/pkgs/development/python-modules/pycangjie/default.nix
index ac56d58a1734..b8b700e39af1 100644
--- a/pkgs/development/python-modules/pycangjie/default.nix
+++ b/pkgs/development/python-modules/pycangjie/default.nix
@@ -1,28 +1,24 @@
-{ stdenv, fetchurl, bash, autoconf, automake, libtool, pkgconfig, libcangjie
-, sqlite, python, cython
-}:
+{ stdenv, fetchurl, file, libtool, pkgconfig, libcangjie, sqlite, python, cython }:
 
 stdenv.mkDerivation rec {
   name = "pycangjie-${version}";
-  version = "1.0";
+  version = "1.1";
 
   src = fetchurl {
     name = "${name}.tar.gz";
-    url = "https://github.com/Cangjians/pycangjie/archive/v${version}.tar.gz";
-    sha256 = "1wx0m0chcpgxhj6cdxrwyi8hq05xlbap1ifs0wzb6nkglir0sb4j";
+    url = "http://cangjians.github.io/downloads/pycangjie/cangjie-${version}.tar.xz";
+    sha256 = "0vxcr302467lb99j9j9xdw8fh4dm78gydfcgvjjqby40xh9i4fcp";
   };
 
   buildInputs = [
-    autoconf automake libtool pkgconfig libcangjie sqlite python cython
+    file libtool pkgconfig libcangjie sqlite python cython
   ];
 
   preConfigure = ''
-    find . -name '*.sh' -exec sed -e 's@#!/bin/bash@${bash}/bin/bash@' -i '{}' ';'
+    sed -i 's@/usr/bin/file@${file}/bin/file@' configure
     sed -i 's@/usr@${libcangjie}@' tests/__init__.py
   '';
 
-  configureScript = "./autogen.sh";
-
   doCheck = true;
 
   meta = with stdenv.lib; {
