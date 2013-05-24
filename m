From: "Zef Hemel" <zef@zef.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Upgrade to node 0.10 and fix Mac support.
Date: Fri, 24 May 2013 12:29:15 +0000
Message-ID: <558.patch.d2541e5965a0@nixpkgs.nixlore.dev>
In-Reply-To: <558@nixpkgs.nixlore.dev>
References: <558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558/commits/d2541e5965a0e51ba1710673ce3621efdd7dd01b
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/default.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index f9c3d9d27d3e..d501f16cca6c 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, openssl, python, zlib, v8, utillinux }:
 
 stdenv.mkDerivation rec {
-  version = "0.8.23";
+  version = "0.10.7";
   name = "nodejs-${version}";
 
   src = fetchurl {
-    url = "http://nodejs.org/dist/v${version}/node-v${version}.tar.gz";
-    sha256 = "17gdvv0q95v5dn9mbwrm3pxcchfgmlwa7pamwsam9hpdi9ik491q";
+    url = http://nodejs.org/dist/v0.10.7/node-v0.10.7.tar.gz;
+    sha256 = "1q15siga6b3rxgrmy42310cdya1zcc2dpsrchidzl396yl8x5l92";
   };
 
   configureFlags = [
@@ -24,11 +24,7 @@ stdenv.mkDerivation rec {
   # Expose the host compiler on darwin, which is the only compiler capable of building it
   preConfigure = stdenv.lib.optionalString stdenv.isDarwin ''
     export OLDPATH=$PATH
-    export PATH=/usr/bin:$PATH
-  '';
-
-  prePatch = ''
-    sed -e 's|^#!/usr/bin/env python$|#!${python}/bin/python|g' -i tools/{*.py,waf-light,node-waf} configure
+    export PATH=/usr/bin:/usr/sbin:$PATH
   '';
 
   postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
