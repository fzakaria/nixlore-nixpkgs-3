From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uriparser: 0.8.2 -> 0.8.4
Date: Fri, 03 Mar 2017 18:04:46 +0000
Message-ID: <23456.patch.b79306d29810@nixpkgs.nixlore.dev>
In-Reply-To: <23456@nixpkgs.nixlore.dev>
References: <23456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23456/commits/b79306d29810d0a1ce53ba9bf4c7979ba3ced59e
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minor version bump.
Fixed the Makefile for the doc : there is no .map files to install in this release since dot outputs images in PNG and SVG
---
 pkgs/development/libraries/uriparser/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/uriparser/default.nix b/pkgs/development/libraries/uriparser/default.nix
index 7ac655e1d88a..afc5242e4fea 100644
--- a/pkgs/development/libraries/uriparser/default.nix
+++ b/pkgs/development/libraries/uriparser/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, cpptest, pkgconfig }:
+{ stdenv, fetchurl, cpptest, pkgconfig, doxygen, graphviz }:
 
 stdenv.mkDerivation rec {
   name = "uriparser-${version}";
@@ -9,9 +9,16 @@ stdenv.mkDerivation rec {
     sha256 = "08vvcmg4mcpi2gyrq043c9mfcy3mbrw6lhp86698hx392fjcsz6f";
   };
   
-  configureFlags = "--disable-doc";
   
-  buildInputs = [ cpptest pkgconfig ];
+  buildInputs = [ cpptest pkgconfig doxygen graphviz ];
+  
+  # There is actually no .map files to install in doc for v0.8.4
+  # (dot outputs only SVG and PNG in this release)
+  preBuild = ''
+    substituteInPlace doc/Makefile.am --replace " html/*.map" ""
+    substituteInPlace doc/Makefile.in --replace " html/*.map" ""
+  '';
+  
   
   meta = with stdenv.lib; {
     homepage = http://uriparser.sourceforge.net/;
