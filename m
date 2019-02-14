From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] system.requiredKernelConfig: packages contraints
Date: Thu, 14 Feb 2019 10:25:31 +0000
Message-ID: <55755.patch.795222200d08@nixpkgs.nixlore.dev>
In-Reply-To: <55755@nixpkgs.nixlore.dev>
References: <55755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55755/commits/795222200d081357a8c67edc34937fdfba2f202e
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This lets packages define a meta.requiredKernelConfig to check for some specific
kernel configurations.

Right now this does it only for the booted kernel (hopefully the required config
could be checked against an arbitrary kernel).

The hope is to then add a knob that builds a configuration (thanks to kernel
structured config) satisfying the constraints.
---
 lib/default.nix                               |  3 ++
 lib/kernel.nix                                | 37 ++++++++++++++++++-
 nixos/modules/system/boot/kernel.nix          |  7 +++-
 .../os-specific/linux/openvswitch/default.nix |  1 +
 4 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index dbb90081b2c3..a19af37ee333 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -52,6 +52,9 @@ let
     # back-compat aliases
     platforms = systems.forMeta;
 
+    # kernel
+    kernel = callLibs ./kernel.nix;
+
     inherit (builtins) add addErrorContext attrNames concatLists
       deepSeq elem elemAt filter genericClosure genList getAttr
       hasAttr head isAttrs isBool isInt isList isString length
diff --git a/lib/kernel.nix b/lib/kernel.nix
index 5923011774b1..493b93763e52 100644
--- a/lib/kernel.nix
+++ b/lib/kernel.nix
@@ -1,4 +1,4 @@
-{ lib, version }:
+{ lib, version ? null }:
 
 with lib;
 rec {
@@ -15,7 +15,42 @@ rec {
 
   yes      = { tristate    = "y"; };
   no       = { tristate    = "n"; };
+  enable   = { tristate    = "e"; };
   module   = { tristate    = "m"; };
   freeform = x: { freeform = x; };
 
+  # copy/pasted from boot/kernel.nix
+      isYes = option: {
+        assertion = config: config.isYes option;
+        message = "CONFIG_${option} is not yes!";
+        configLine = "CONFIG_${option}=y";
+      };
+
+      isNo = option: {
+        assertion = config: config.isNo option;
+        message = "CONFIG_${option} is not no!";
+        configLine = "CONFIG_${option}=n";
+      };
+
+      isModule = option: {
+        assertion = config: config.isModule option;
+        message = "CONFIG_${option} is not built as a module!";
+        configLine = "CONFIG_${option}=m";
+      };
+
+      ### Usually you will just want to use these two
+      # True if yes or module
+      isEnabled = option: {
+        assertion = config: config.isEnabled option;
+        message = "CONFIG_${option} is not enabled!";
+        configLine = "CONFIG_${option}=y";
+      };
+
+      # True if no or omitted
+      isDisabled = option: {
+        assertion = config: config.isDisabled option;
+        message = "CONFIG_${option} is not disabled!";
+        configLine = "CONFIG_${option}=n";
+      };
+
 }
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 8ea05ed14687..6c84445356ca 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -13,6 +13,11 @@ let
       ${concatStringsSep "\n" config.boot.kernelModules}
     '';
 
+  requiredKernelConfigFromPackages = pkgs:
+  let
+    requiredKernelConfigs = map (x: x.meta.requiredKernelConfig or []) pkgs;
+  in
+  foldr (a: b: a ++ b) [] requiredKernelConfigs;
 in
 
 {
@@ -298,7 +303,7 @@ in
       # !!! Should this really be needed?
       (isYes "MODULES")
       (isYes "BINFMT_ELF")
-    ];
+    ] ++ requiredKernelConfigFromPackages config.environment.systemPackages;
 
     # nixpkgs kernels are assumed to have all required features
     assertions = if config.boot.kernelPackages.kernel ? features then [] else
diff --git a/pkgs/os-specific/linux/openvswitch/default.nix b/pkgs/os-specific/linux/openvswitch/default.nix
index a2a272f1b3a5..245c35c0aaf5 100644
--- a/pkgs/os-specific/linux/openvswitch/default.nix
+++ b/pkgs/os-specific/linux/openvswitch/default.nix
@@ -59,6 +59,7 @@ in stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     platforms = platforms.linux;
+    requiredKernelConfig = [ (stdenv.lib.kernel.isEnabled "OPENVSWITCH") ];
     description = "A multilayer virtual switch";
     longDescription =
       ''
