From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove io.js
Date: Sat, 19 Sep 2015 13:45:23 +0000
Message-ID: <9941.patch.fbe9201a8ad9@nixpkgs.nixlore.dev>
In-Reply-To: <9941@nixpkgs.nixlore.dev>
References: <9941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9941/commits/fbe9201a8ad9f06cc2f328376821fc659e757e30
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since they're merged with nodejs and nodejs is updated to 4.1
---
 pkgs/development/web/iojs/default.nix | 36 -------------------
 pkgs/development/web/iojs/update-iojs | 50 ---------------------------
 pkgs/top-level/all-packages.nix       |  4 ---
 3 files changed, 90 deletions(-)
 delete mode 100644 pkgs/development/web/iojs/default.nix
 delete mode 100755 pkgs/development/web/iojs/update-iojs

diff --git a/pkgs/development/web/iojs/default.nix b/pkgs/development/web/iojs/default.nix
deleted file mode 100644
index 6a0c8ca512e8..000000000000
--- a/pkgs/development/web/iojs/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ stdenv, fetchurl, python, utillinux, openssl_1_0_2, http-parser, zlib, libuv }:
-
-let
-  version = "3.1.0";
-  inherit (stdenv.lib) optional maintainers licenses platforms;
-in stdenv.mkDerivation {
-  name = "iojs-${version}";
-
-  src = fetchurl {
-    url = "https://iojs.org/dist/v${version}/iojs-v${version}.tar.gz";
-    sha256 = "15qh5pscg3588hyf4yfhma34gjkg87v5i4xzxj804g6m52m6y727";
-  };
-
-  prePatch = ''
-    sed -e 's|^#!/usr/bin/env python$|#!${python}/bin/python|g' -i configure
-  '';
-
-  configureFlags = [ "--shared-openssl" "--shared-http-parser" "--shared-zlib" "--shared-libuv" ];
-
-  # iojs has --enable-static but no --disable-static. Automatically adding --disable-static
-  # causes configure to fail, so don't add --disable-static.
-  dontDisableStatic = true;
-
-  buildInputs = [ python openssl_1_0_2 http-parser zlib libuv ] ++ (optional stdenv.isLinux utillinux);
-  setupHook = ../nodejs/setup-hook.sh;
-
-  passthru.interpreterName = "iojs";
-
-  meta = {
-    description = "A friendly fork of Node.js with an open governance model";
-    homepage = https://iojs.org/;
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.havvy ];
-  };
-}
diff --git a/pkgs/development/web/iojs/update-iojs b/pkgs/development/web/iojs/update-iojs
deleted file mode 100755
index 837238f27c62..000000000000
--- a/pkgs/development/web/iojs/update-iojs
+++ /dev/null
@@ -1,50 +0,0 @@
-#!/bin/sh
-#
-# Fetch the latest io.js release (stable/nightly) and update
-# `default.nix` in this directory.
-#
-# Call this from the root of your nixpkgs directory.
-#
-
-set -e
-
-HERE="$(dirname "$0")"
-
-latest() {
-    curl -s "$1" | grep 'href="v' \
-        | tail -1 | sed 's/.*href="v//;s/\/".*//'
-}
-
-latest_log() {
-    echo "Getting latest $1 version from $2" >&2
-    version=$(latest "$2")
-    echo "version -> $version" >&2
-    echo "$version"
-}
-
-url() {
-    nix-instantiate -A "$1" \
-        | xargs cat \
-        | sed 's/.*"urls","//;s/".*//'
-}
-
-hash() {
-    nix-prefetch-url "$1"
-}
-
-hash_log() {
-    echo "Finding hash for $1" >&2
-    value=$(hash "$1")
-    echo "hash -> $value" >&2
-    echo "$value"
-}
-
-stableVersion=$(latest_log stable 'https://iojs.org/dist/')
-stableHash=$(hash_log "$(url iojs.src)")
-
-sed -i \
-    "/version = /s/\"[^\"]*\"/\"$stableVersion\"/" \
-    "$HERE/default.nix"
-sed -i \
-    "/sha256 = /s/\"[^\"]*\"/\"$stableHash\"/" \
-    "$HERE/default.nix"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c009ea0d39b0..8390b16def93 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2031,10 +2031,6 @@ let
   else
     nodePackages_4_1;
 
-  iojs = callPackage ../development/web/iojs { libuv = libuvVersions.v1_6_1; };
-
-  iojsPackages = callPackage ./node-packages.nix { self = iojsPackages; nodejs = iojs; };
-
   npm2nix = nodePackages.npm2nix;
 
   ldapvi = callPackage ../tools/misc/ldapvi { };
