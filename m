From: "Zef Hemel" <zef@zef.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] No longer use external v8, causes too much trouble for too little gain.
Date: Fri, 24 May 2013 12:29:16 +0000
Message-ID: <558.patch.1b5ddacc887e@nixpkgs.nixlore.dev>
In-Reply-To: <558@nixpkgs.nixlore.dev>
References: <558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558/commits/1b5ddacc887e953e4cb641cbdda75def70a21c60
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index d501f16cca6c..1bae2ee3e7fe 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, openssl, python, zlib, v8, utillinux }:
+{ stdenv, fetchurl, openssl, python, zlib, utillinux }:
 
 stdenv.mkDerivation rec {
   version = "0.10.7";
@@ -12,14 +12,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--openssl-includes=${openssl}/include"
     "--openssl-libpath=${openssl}/lib"
-  ]
-  ++ (if !stdenv.isDarwin then [ # Shared V8 is broken on Mac OS X. Who can fix V8 on Darwin makes me very happy, but I gave up studying python-gyp.
-    "--shared-v8"
-    "--shared-v8-includes=${v8}/includes"
-    "--shared-v8-libpath=${v8}/lib"
-  ] else []);
-
-  #patches = stdenv.lib.optional stdenv.isDarwin ./no-arch-flag.patch;
+  ];
 
   # Expose the host compiler on darwin, which is the only compiler capable of building it
   preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
@@ -31,13 +24,11 @@ stdenv.mkDerivation rec {
     export PATH=$OLDPATH
   '' + ''
     sed -e 's|^#!/usr/bin/env node$|#!'$out'/bin/node|' -i $out/lib/node_modules/npm/bin/npm-cli.js
-  '' /*+ stdenv.lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change libv8.dylib ${v8}/lib/libv8.dylib $out/bin/node
-  ''*/;
+  '';
 
   buildInputs = [ python openssl zlib ]
-    ++ stdenv.lib.optional stdenv.isLinux utillinux
-    ++ stdenv.lib.optional (!stdenv.isDarwin) v8;
+    ++ stdenv.lib.optional stdenv.isLinux utillinux;
+
   setupHook = ./setup-hook.sh;
 
   meta = with stdenv.lib; {
