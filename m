From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: call paxctl on nodejs binary if grsec is enabled
Date: Wed, 09 Nov 2016 12:59:43 +0000
Message-ID: <20276.patch.902a206022f5@nixpkgs.nixlore.dev>
In-Reply-To: <20276@nixpkgs.nixlore.dev>
References: <20276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20276/commits/902a206022f50dd04ef792e24a112511e4cd6255
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 4 +++-
 pkgs/development/web/nodejs/v4.nix     | 4 ++--
 pkgs/development/web/nodejs/v5.nix     | 4 ++--
 pkgs/development/web/nodejs/v6.nix     | 4 ++--
 pkgs/development/web/nodejs/v7.nix     | 4 ++--
 5 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a45a95680b1c..bd10ce65e7b3 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool, fetchpatch
+, pkgconfig, runCommand, which, libtool, fetchpatch, paxctl, config
 , callPackage
 , darwin ? null
 , enableNpm ? true
@@ -30,6 +30,7 @@ in
     buildInputs = optionals stdenv.isDarwin [ CoreServices ApplicationServices ]
     ++ [ python2 which zlib libuv openssl ]
     ++ optionals stdenv.isLinux [ utillinux http-parser ]
+    ++ optionals config.security.grsecurity.enable [paxctl]
     ++ optionals stdenv.isDarwin [ pkgconfig libtool ];
 
     configureFlags = sharedConfigureFlags ++ [ "--without-dtrace" ] ++ extraConfigFlags;
@@ -57,6 +58,7 @@ in
 
     postInstall = ''
       PATH=$out/bin:$PATH patchShebangs $out
+      ${optionalString config.security.grsecurity.enable "paxctl -Cm $out/bin/node"}
     '';
 
     meta = {
diff --git a/pkgs/development/web/nodejs/v4.nix b/pkgs/development/web/nodejs/v4.nix
index 04ea7086f74c..b3b028b395d0 100644
--- a/pkgs/development/web/nodejs/v4.nix
+++ b/pkgs/development/web/nodejs/v4.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool, fetchpatch
+{ stdenv, config, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
+, pkgconfig, runCommand, which, libtool, fetchpatch, paxctl
 , callPackage
 , darwin ? null
 , enableNpm ? true
diff --git a/pkgs/development/web/nodejs/v5.nix b/pkgs/development/web/nodejs/v5.nix
index 7cd406abd2cd..4a4067890e46 100644
--- a/pkgs/development/web/nodejs/v5.nix
+++ b/pkgs/development/web/nodejs/v5.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool
+{ stdenv, config, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
+, pkgconfig, runCommand, which, libtool, paxctl
 , callPackage
 }@args:
 
diff --git a/pkgs/development/web/nodejs/v6.nix b/pkgs/development/web/nodejs/v6.nix
index 50bd2cb672e3..81719a6aca65 100644
--- a/pkgs/development/web/nodejs/v6.nix
+++ b/pkgs/development/web/nodejs/v6.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool, fetchpatch
+{ stdenv, config, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
+, pkgconfig, runCommand, which, libtool, fetchpatch, paxctl
 , callPackage
 , darwin ? null
 , enableNpm ? true
diff --git a/pkgs/development/web/nodejs/v7.nix b/pkgs/development/web/nodejs/v7.nix
index 420f2b0412f0..b44faa5cf6fc 100644
--- a/pkgs/development/web/nodejs/v7.nix
+++ b/pkgs/development/web/nodejs/v7.nix
@@ -1,5 +1,5 @@
-{ stdenv, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool, fetchpatch
+{ stdenv, config, fetchurl, openssl, python2, zlib, libuv, v8, utillinux, http-parser
+, pkgconfig, runCommand, which, libtool, fetchpatch, paxctl
 , callPackage
 , darwin ? null
 , enableNpm ? true
