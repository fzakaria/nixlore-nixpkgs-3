From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Wrap nghttpx to provide the python interpreter
Date: Fri, 18 Aug 2017 19:29:03 +0000
Message-ID: <28376.patch.b0a28f53bac9@nixpkgs.nixlore.dev>
In-Reply-To: <28376@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376/commits/b0a28f53bac9f76a3dc6d3c81d67fb4f8769e5a3
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... makeWrapper belongs in nativeBuildInputs
---
 pkgs/development/libraries/nghttp2/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
index d534cd59bd83..fc0bb0c08c32 100644
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ b/pkgs/development/libraries/nghttp2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, pkgconfig
+{ stdenv, fetchurl, pkgconfig, fetchurlBoot, python, makeWrapper
 
 # Optional Dependencies
 , openssl ? null, libev ? null, zlib ? null, c-ares ? null
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "out" "dev" "lib" ];
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig makeWrapper ];
   buildInputs = [ openssl libev zlib c-ares ]
     ++ optional enableHpack jansson
     ++ optional enableAsioLib boost
@@ -40,6 +40,18 @@ stdenv.mkDerivation rec {
 
   #doCheck = true;  # requires CUnit ; currently failing at test_util_localtime_date in util_test.cc
 
+  # nghttpx needs the python interpreter for cert ocsp stapling,
+  # otherwise it errors with /usr/bin/env python not found.
+  postInstall = 
+    let
+      pythonBoot = python.override {
+        fetchurl = fetchurlBoot;
+      };
+    in
+      ''
+        wrapProgram $bin/bin/nghttpx --prefix PATH : ${pythonBoot}/bin
+      '';
+
   meta = with stdenv.lib; {
     homepage = https://nghttp2.org/;
     description = "A C implementation of HTTP/2";
