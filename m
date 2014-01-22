From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: Fix running lib.overrideDerivation on the kernel
Date: Wed, 22 Jan 2014 01:11:07 +0000
Message-ID: <1566.patch.88aff54b0db2@nixpkgs.nixlore.dev>
In-Reply-To: <1566@nixpkgs.nixlore.dev>
References: <1566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1566/commits/88aff54b0db212405a45e927febdd9f7574a5e05
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we ran lib.overrideDerivation on the kernel derivation to override the way
it's built, it wouldn't keep the 'features' attribute, so the modified kernel
wouldn't work on NixOS because there are other expressions that look into that
attribute.

We fix this by adding the 'features' attr to the 'passthru' attr. When
lib.overrideDerivation gets called on a derivation, the attributes in 'passthru'
automatically get added to the new (returned) derivation. This way 'features'
will also be available on overriden derivations.
---
 pkgs/os-specific/linux/kernel/generic.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 2e3520c61ce0..d8d8ff1012e4 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -97,7 +97,7 @@ let
     installPhase = "mv .config $out";
   };
 
-  kernel = buildLinux {
+  kernel_nofp = buildLinux {
     inherit version modDirVersion src kernelPatches;
 
     configfile = configfile.nativeDrv or configfile;
@@ -109,6 +109,17 @@ let
     crossConfig = { CONFIG_MODULES = "y"; CONFIG_FW_LOADER = "m"; };
   };
 
+  # Combine the `features' attribute sets of all the kernel patches.
+  fullFeatures = lib.fold (x: y: (x.features or {}) // y) features kernelPatches;
+
+  # We add `features' to `passthru', so that derivations overriden by
+  # lib.overrideDerivation also keep the `features' attr.
+  kernel = kernel_nofp // {
+    passthru = kernel_nofp.passthru // {
+      features = fullFeatures;
+    };
+  };
+
   configWithPlatform = kernelPlatform:
     import ./common-config.nix { inherit stdenv version kernelPlatform extraConfig; };
 
@@ -116,9 +127,7 @@ let
   configCross = configWithPlatform stdenv.cross.platform;
 
   passthru = {
-    # Combine the `features' attribute sets of all the kernel patches.
-    features = lib.fold (x: y: (x.features or {}) // y) features kernelPatches;
-
+    features = fullFeatures;
     meta = kernel.meta // extraMeta;
   };
 
