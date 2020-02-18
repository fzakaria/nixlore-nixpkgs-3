From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_0_32: Fix hydra build
Date: Tue, 18 Feb 2020 00:00:32 +0000
Message-ID: <80389.patch.fc1bbc0f0465@nixpkgs.nixlore.dev>
In-Reply-To: <80389@nixpkgs.nixlore.dev>
References: <80389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80389/commits/fc1bbc0f0465cd78fa8d05a82abf400e7f8d33f3
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there might be hydra machines that run an older version of Nix
where https://github.com/NixOS/nix/pull/2878 is not yet included
(unconfirmed)

In addition crystal 0.32.1 has a bug that only occurs when there is no
tty: https://github.com/crystal-lang/crystal/issues/8609

Combining this lead to a crystal build failing: https://hydra.nixos.org/build/113074265

This fixes that probably rather uncommon occurence by applying the
upstream fix for the bug: https://github.com/crystal-lang/crystal/issues/8609
---
 pkgs/development/compilers/crystal/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 124643443482..35f276169cc7 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, fetchurl, makeWrapper
+{ stdenv, lib, fetchFromGitHub, fetchurl, fetchpatch, makeWrapper
 , coreutils, git, gmp, nettools, openssl_1_0_2, readline, tzdata, libxml2, libyaml
 , boehmgc, libatomic_ops, pcre, libevent, libiconv, llvm, clang, which, zlib, pkgconfig
 , callPackage }:
@@ -44,10 +44,10 @@ let
     ++ stdenv.lib.optionals stdenv.isDarwin [ libiconv ];
 
 
-  generic = ({ version, sha256, binary, doCheck ? true, extraBuildInputs ? [] }:
+  generic = ({ version, sha256, binary, doCheck ? true, extraBuildInputs ? [], patches ? [] }:
   lib.fix (compiler: stdenv.mkDerivation {
     pname = "crystal";
-    inherit doCheck version;
+    inherit doCheck version patches;
 
     src = fetchFromGitHub {
       owner  = "crystal-lang";
@@ -269,6 +269,13 @@ in rec {
     version = "0.32.1";
     sha256  = "120ndi3nhh2r52hjvhwfb49cdggr1bzdq6b8xg7irzavhjinfza6";
     binary = binaryCrystal_0_31;
+    patches = [
+      # https://github.com/crystal-lang/crystal/pull/8673, can be removed in 0.33.0
+      (fetchpatch {
+        url = "https://github.com/crystal-lang/crystal/commit/0ae289dd05aa372fa37a7c6fc6777810a2f42d26.patch";
+        sha256 = "0dsqppnbdxfqk7xb554mlklwc30jyhkyq8lc1diwz8ng9c1qlqfa";
+      })
+    ];
   };
 
   crystal = crystal_0_32;
