From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] spidermonkey_52: fix build on Darwin
Date: Fri, 25 Jan 2019 12:42:52 +0000
Message-ID: <54573.patch.2565603293b7@nixpkgs.nixlore.dev>
In-Reply-To: <54573@nixpkgs.nixlore.dev>
References: <54573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54573/commits/2565603293b7bac817d5a3b525461224d44755cf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__sincos fix taken from 4b71fe6d863e6b774b56c3a06d8ec2bcb8763df3.
---
 pkgs/development/interpreters/spidermonkey/52.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/52.nix b/pkgs/development/interpreters/spidermonkey/52.nix
index ea96e5ed334a..fb656663afb9 100644
--- a/pkgs/development/interpreters/spidermonkey/52.nix
+++ b/pkgs/development/interpreters/spidermonkey/52.nix
@@ -1,4 +1,6 @@
-{ stdenv, fetchurl, fetchpatch, autoconf213, pkgconfig, perl, python2, zip, which, readline, icu, zlib, nspr }:
+{ stdenv, lib, fetchurl, fetchpatch, darwin
+, autoconf213, pkgconfig, perl, python2, zip, which, readline, icu, zlib, nspr
+}:
 
 let
   version = "52.9.0";
@@ -13,7 +15,8 @@ in stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
   setOutputFlags = false; # Configure script only understands --includedir
 
-  buildInputs = [ readline icu zlib nspr ];
+  buildInputs = [ readline icu zlib nspr ]
+    ++ lib.optional stdenv.isDarwin darwin.libobjc;
   nativeBuildInputs = [ autoconf213 pkgconfig perl which python2 zip ];
 
   # Apparently this package fails to build correctly with modern compilers, which at least
@@ -31,6 +34,10 @@ in stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace js/src/jsmath.cpp --replace 'defined(HAVE___SINCOS)' 0
+  '';
+
   preConfigure = ''
     export CXXFLAGS="-fpermissive"
     export LIBXUL_DIST=$out
@@ -49,7 +56,7 @@ in stdenv.mkDerivation rec {
     "--with-intl-api"
     "--enable-readline"
     "--enable-shared-js"
-  ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl "--disable-jemalloc";
+  ] ++ lib.optional stdenv.hostPlatform.isMusl "--disable-jemalloc";
 
   enableParallelBuilding = true;
 
@@ -64,6 +71,6 @@ in stdenv.mkDerivation rec {
     homepage = https://developer.mozilla.org/en/SpiderMonkey;
     license = licenses.gpl2; # TODO: MPL/GPL/LGPL tri-license.
     maintainers = [ maintainers.abbradar ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
