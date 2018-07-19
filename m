From: "Matthew Bauer" <matthew.bauer@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell: remove unused LDFLAGS in generic-builder
Date: Thu, 19 Jul 2018 19:03:24 +0000
Message-ID: <43825.patch.bd6b9451d77b@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825/commits/bd6b9451d77be4e0283eae353273caddfd149d35
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once haskell has found a package.conf.d file, it no longer needs the
traditional -L flag. This commit removes the additional arguments from
NIX_LDFLAGS to prevent some systems from hitting the ARG_MAX limit.
This should accomplish the same thing as moving the $libdir somewhere
else without some of the breakages that would come with

/cc @angerman @peti @ericson2314

- also remove NIX_BUILD_LDFLAGS

- protect against accidental removal of added flags

in the generic-builder, we want to make sure the NIX_LDFLAGS removal
hack only removes the flags that have been added. We make sure that
for instance the pattern:

  -L/nix/store/...-hello-1.0/lib

Doesn’t also remove

  -L/nix/store/...-hello-1.0/lib64

Which must have been added by someone manually (or gotten by some
other setup hook).
---
 .../haskell-modules/configuration-nix.nix           |  4 ++--
 .../development/haskell-modules/generic-builder.nix | 13 +++++++++++++
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 4e62d4705063..807325f29de9 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -145,8 +145,8 @@ self: super: builtins.intersectAttrs super {
   gtksourceview2 = addPkgconfigDepend super.gtksourceview2 pkgs.gtk2;
   gtk-traymanager = addPkgconfigDepend super.gtk-traymanager pkgs.gtk3;
 
-  # Add necessary reference to gtk3 package, plus specify needed dbus version, plus turn on strictDeps to fix build
-  taffybar = ((addPkgconfigDepend super.taffybar pkgs.gtk3).overrideDerivation (drv: { strictDeps = true; }));
+  # Add necessary reference to gtk3 package
+  taffybar = addPkgconfigDepend super.taffybar pkgs.gtk3;
 
   # Add necessary reference to gtk3 package
   gi-dbusmenugtk3 = addPkgconfigDepend super.gi-dbusmenugtk3 pkgs.gtk3;
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 80274f515c52..c8f3ed0f40b5 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -213,6 +213,19 @@ let
 
   buildPkgDb = ghcName: packageConfDir: ''
     if [ -d "$p/lib/${ghcName}/package.conf.d" ]; then
+
+      # Remove ldflags to lessen number of args. Once we have found a
+      # package config for this package we can safely assume that GHC
+      # can use the package configuration to discover everything. That
+      # means it should not need the traditional unix style `-L' flag
+      # anymore. This is kind of a hack but one that can cut down on
+      # LDFLAGS tremendously helping to alleviate the ARG_MAX limit
+      # issue found in Nixpkgs.
+      NIX_LDFLAGS=$(echo "$NIX_LDFLAGS" | \
+                    sed "s,-L$p/lib\( \+\|$\),,g")
+      NIX_BUILD_LDFLAGS=$(echo "$NIX_BUILD_LDFLAGS" | \
+                          sed "s,-L$p/lib\( \+\|$\),,g")
+
       cp -f "$p/lib/${ghcName}/package.conf.d/"*.conf ${packageConfDir}/
       continue
     fi
