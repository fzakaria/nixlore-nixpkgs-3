From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] stdenv: add hardeningSupported (only gcc5 for now)
Date: Thu, 13 Oct 2016 12:51:04 +0000
Message-ID: <19512.patch.cfb5d1e4a3f3@nixpkgs.nixlore.dev>
In-Reply-To: <19512@nixpkgs.nixlore.dev>
References: <19512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19512/commits/cfb5d1e4a3f3e4be9fe163f4e2df9390ec79dfae
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an attribute to the cc derivation that indicates which
hardening flags are supported.

Fixes #18995:
nix-shell -p uses stdenvNoCC to build the environment. Thus
stdenv.cc.cc.hardeningSupported is undefined and no hardening flags are
turned on.
---
 pkgs/development/compilers/gcc/5/default.nix |  6 ++++--
 pkgs/stdenv/generic/default.nix              |  1 +
 pkgs/stdenv/generic/hardening.nix            | 12 ++++++++++--
 3 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index 3d75c0e76daa..a3ae68822bca 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -508,8 +508,10 @@ stdenv.mkDerivation ({
       ]
     else null;
 
-  passthru =
-    { inherit langC langCC langObjC langObjCpp langAda langFortran langVhdl langGo version; isGNU = true; };
+  passthru = {
+    inherit langC langCC langObjC langObjCpp langAda langFortran langVhdl langGo version; isGNU = true;
+    hardeningSupported = [ "fortify" "stackprotector" "pic" "strictoverflow" "format" "relro" "bindnow" ];
+  };
 
   inherit enableParallelBuilding enableMultilib;
 
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 44632abb43ff..e0155d17770b 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -208,6 +208,7 @@ let
           inherit (import ./hardening.nix {
             inherit lib;
             inherit hardeningEnable hardeningDisable;
+            hardeningSupported = result.cc.cc.hardeningSupported or [];
           }) hardeningCFlags hardeningLDFlags;
 
           # Inputs built by the cross compiler.
diff --git a/pkgs/stdenv/generic/hardening.nix b/pkgs/stdenv/generic/hardening.nix
index e9cd554ebe77..b964e1069a93 100644
--- a/pkgs/stdenv/generic/hardening.nix
+++ b/pkgs/stdenv/generic/hardening.nix
@@ -1,4 +1,9 @@
-{ lib, hardeningEnable, hardeningDisable }:
+{ lib
+# toolchain supported flags
+, hardeningSupported
+# package level flags
+, hardeningEnable, hardeningDisable
+}:
 let
 inherit (builtins) filter map elem;
 inherit (lib) getAttr concatMap flip;
@@ -35,7 +40,10 @@ hardeningFlagMap = {
 # filter out disabled flags
 enabledFlags = filter (x: ! elem x hardeningDisable) hardeningEnable;
 
-enabledFlagsMap = map (flip getAttr hardeningFlagMap) enabledFlags;
+# filter out unsupported flags
+supportedEnabledFlags = filter (flip elem hardeningSupported) enabledFlags;
+
+enabledFlagsMap = map (flip getAttr hardeningFlagMap) supportedEnabledFlags;
 
 in {
   hardeningCFlags = concatMap (x: x.C or []) enabledFlagsMap;
