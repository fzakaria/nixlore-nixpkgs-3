From: "Utku Demir" <utdemir@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove nodejs-unstable package
Date: Sat, 19 Sep 2015 13:51:35 +0000
Message-ID: <9942.patch.5868aaf39565@nixpkgs.nixlore.dev>
In-Reply-To: <9942@nixpkgs.nixlore.dev>
References: <9942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9942/commits/5868aaf39565d2ebe0c2b8ef54762fb2926b29fe
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package was same as the main nodejs package since the given
unstableVersion flag is noop.
---
 pkgs/development/web/nodejs/default.nix | 2 +-
 pkgs/top-level/all-packages.nix         | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 574f0514105e..0f41723ee94a 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, openssl, python, zlib, libuv, v8, utillinux, http-parser
-, pkgconfig, runCommand, which, libtool, unstableVersion ? false
+, pkgconfig, runCommand, which, libtool
 }:
 
 # nodejs 0.12 can't be built on armv5tel. Armv6 with FPU, minimum I think.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1e9db0ed6c1..5a06496f7715 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2015,7 +2015,6 @@ let
     libuv = libuvVersions.v1_6_1;
     libtool = darwin.cctools;
   };
-  nodejs-unstable = callPackage ../development/web/nodejs { libuv = libuvVersions.v1_2_0; unstableVersion = true; };
   nodejs-0_10 = callPackage ../development/web/nodejs/v0_10.nix {
     libtool = darwin.cctools;
     inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices Carbon Foundation;
