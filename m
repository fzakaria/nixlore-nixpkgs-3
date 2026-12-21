From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/wrappers: move unsecvars_header into glibc passthru
Date: Mon, 21 Dec 2026 11:50:27 +0000
Message-ID: <605470.patch.7300815c62e6@nixpkgs.nixlore.dev>
In-Reply-To: <605470@nixpkgs.nixlore.dev>
References: <605470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605470/commits/7300815c62e64c195b09470f32abacfc6e706e1f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221115027.9dNzeVA7xBXODbStF6mICJ82zt-PDsI-tdE2mb043rc@z>

Maintainers of glibc should be aware this is something that exists.

This header should also not be in the module system forever. I plan to
migrate wrappers to use an overlayfs-based mechanism, at which point we
can't apply environment filtering in a tiny static C binary. Because
capability wrappers lose AT_SECURE after reexec, this requires adding
environment filtering into `makeBinaryWrapper` if `AT_SECURE` is set. That
mechanism requires the unsecvars header to be available as part of pkgs/.
---
 nixos/modules/security/wrappers/default.nix  | 20 +---------------
 nixos/modules/security/wrappers/wrapper.nix  |  4 ++--
 pkgs/development/libraries/glibc/default.nix | 24 ++++++++++++++++++++
 3 files changed, 27 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 01fbbb3dd125..73c02f1a1e8c 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -20,25 +20,7 @@ let
     sourceProg:
     pkgs.pkgsStatic.callPackage ./wrapper.nix {
       inherit sourceProg;
-
-      # glibc definitions of insecure environment variables
-      #
-      # We extract the single header file we need into its own derivation,
-      # so that we don't have to pull full glibc sources to build wrappers.
-      #
-      # They're taken from pkgs.glibc so that we don't have to keep as close
-      # an eye on glibc changes. Not every relevant variable is in this header,
-      # so we maintain a slightly stricter list in wrapper.c itself as well.
-      unsecvars = lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) (
-        { name, ... }:
-        {
-          name = "${name}-unsecvars";
-          installPhase = ''
-            mkdir $out
-            cp sysdeps/generic/unsecvars.h $out
-          '';
-        }
-      );
+      inherit (pkgs.glibc) unsecvars_header; # need to inherit from pkgs instead of pkgsStatic, glibc on musl breaks for some reason
     };
 
   fileModeType =
diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
index 69b55e77fe0d..128674600db0 100644
--- a/nixos/modules/security/wrappers/wrapper.nix
+++ b/nixos/modules/security/wrappers/wrapper.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  unsecvars,
+  unsecvars_header,
   linuxHeaders,
   sourceProg,
   debug ? false,
@@ -38,6 +38,6 @@ stdenv.mkDerivation {
     ''
     + ''
       mkdir -p $out/bin
-      $CC $CFLAGS ${./wrapper.c} -I${unsecvars} -o $out/bin/security-wrapper
+      $CC $CFLAGS ${./wrapper.c} -I${unsecvars_header} -o $out/bin/security-wrapper
     '';
 }
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index c5152ae49eee..4d74d34be668 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -13,6 +13,7 @@
   coreutils,
   replaceVars,
   libidn2,
+  srcOnly,
 }:
 
 let
@@ -218,6 +219,29 @@ in
           inherit libgcc;
         }
         // {
+          unsecvars_header = lib.overrideDerivation (srcOnly finalAttrs.finalPackage) (
+            { name, ... }:
+            {
+              # glibc definitions of insecure environment variables
+              # used in nixos/modules/security/wrappers
+              #
+              # We extract the single header file we need into its own derivation,
+              # so that we don't have to pull full glibc sources to build wrappers.
+              #
+              # They're taken from pkgs.glibc so that we don't have to keep as close
+              # an eye on glibc changes. Not every relevant variable is in this header,
+              # so we maintain a slightly stricter list in wrapper.c itself as well.
+              #
+              # Wrappers build as static musl binaries, but reexec into glibc dynamic
+              # binaries for which glibc-specific env vars need to be filtered.
+              name = "${name}-unsecvars";
+              installPhase = ''
+                mkdir $out
+                cp sysdeps/generic/unsecvars.h $out
+              '';
+            }
+          );
+
           tests.withCheck = finalAttrs.finalPackage.overrideAttrs (attrs: {
             doInstallCheck = true;
 
