From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] linux/kernel: deprecate extraConfig in favor of structuredExtraConfig
Date: Mon, 21 Dec 2026 23:11:58 +0000
Message-ID: <605757.patch.98af640808c9@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/98af640808c958075e4a3f484d3c7690c65c01dd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex with GPT-6.3-astra
---
 doc/packages/linux.section.md                 | 12 ++++++--
 doc/release-notes/rl-2705.section.md          |  4 +++
 .../configuration/linux-kernel.chapter.md     | 29 +++++++++----------
 .../manual/release-notes/rl-2705.section.md   |  4 +++
 .../hardware/network/ath-user-regd.nix        |  4 +--
 nixos/modules/services/hardware/rasdaemon.nix | 15 +++++-----
 nixos/modules/system/boot/kernel.nix          |  7 ++---
 pkgs/os-specific/linux/kernel/build.nix       |  2 +-
 pkgs/os-specific/linux/kernel/generic.nix     | 20 +++++++++----
 9 files changed, 57 insertions(+), 40 deletions(-)

diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
index b905fab1b334..1a39d60ae24e 100644
--- a/doc/packages/linux.section.md
+++ b/doc/packages/linux.section.md
@@ -8,13 +8,15 @@ Most kernels packaged in Nixpkgs are built that way, and it will also generate k
 [`pkgs.linuxManualConfig`](https://github.com/NixOS/nixpkgs/blob/d77bda728d5041c1294a68fb25c79e2d161f62b9/pkgs/os-specific/linux/kernel/build.nix) requires a complete configuration to be passed.
 It has fewer additional features than `pkgs.buildLinux`, which provides common configuration values and exposes the `features` attribute, as explained below.
 
-Both functions have an argument `kernelPatches` which should be a list of `{name, patch, extraConfig}` attribute sets, where `name` is the name of the patch (which is included in the kernel’s `meta.description` attribute), `patch` is the patch itself (possibly compressed), and `extraConfig` (optional) is a string specifying extra options to be concatenated to the kernel configuration file (`.config`).
+Both functions accept `kernelPatches`, a list of attribute sets with a `name` and a `patch` (possibly compressed).
+The kernel’s `meta.description` includes the patch names.
+With `pkgs.buildLinux`, each entry can also supply `structuredExtraConfig`. Set `patch = null;` for configuration-only changes.
 
 The kernel derivation created with `pkgs.buildLinux` exports an attribute `features` specifying whether optional functionality is or isn’t enabled. This is used in NixOS to implement kernel-specific behaviour.
 
 If you are using a kernel packaged in Nixpkgs, you can customize it by overriding its arguments. For details on how each argument affects the generated kernel, refer to [the `pkgs.buildLinux` source code](https://github.com/NixOS/nixpkgs/blob/d77bda728d5041c1294a68fb25c79e2d161f62b9/pkgs/os-specific/linux/kernel/generic.nix).
 
-The builder merges `structuredExtraConfig` and legacy `extraConfig` settings into the architecture's defconfig before Kconfig resolves defaults.
+The builder merges `structuredExtraConfig` into the architecture's defconfig before Kconfig resolves defaults.
 With `autoModules = true`, the builder requests modules wherever possible unless you explicitly set the option.
 Set `preferBuiltin = true` to keep built-in defaults when automatically selecting modules.
 Kconfig still enforces dependencies. For example, a driver that depends on a module may itself only be available as a module.
@@ -23,6 +25,12 @@ The builder checks the resulting configuration against your settings.
 An explicit `lib.kernel.no` is satisfied if Kconfig omits a known boolean or tristate option because its dependencies are disabled.
 Unknown options still produce an error unless marked with `lib.kernel.option` or covered by `ignoreConfigErrors`.
 
+The string argument `extraConfig` is deprecated both on `pkgs.buildLinux` and in `kernelPatches` entries.
+Replace `extraConfig = "KGDB y";` with `structuredExtraConfig.KGDB = lib.kernel.yes;`.
+Use `lib.kernel.no` for `n`, `lib.kernel.module` for `m`, and `lib.kernel.freeform "32"` for a value such as `32`.
+For an optional setting such as `FOO? y`, use `structuredExtraConfig.FOO = lib.kernel.option lib.kernel.yes;`.
+During migration, legacy settings still take precedence over structured settings for the same symbol.
+
 :::{.example #ex-overriding-kernel-derivation}
 
 # Overriding the kernel derivation
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b4631cf489dc..df274ec7ba5e 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -91,6 +91,10 @@
 
 - `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
 
+- `pkgs.buildLinux` now warns when you pass `extraConfig` directly or in a `kernelPatches` entry.
+  The string form is deprecated but still works. Replace `extraConfig = "KGDB y";` with `structuredExtraConfig.KGDB = lib.kernel.yes;`.
+  See the [Linux kernel configuration guide](#sec-linux-kernel) for more examples.
+
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 8bce1ae115f9..3a5df2d62a8a 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -41,28 +41,25 @@ command:
 zcat /proc/config.gz
 ```
 
-If you want to change the kernel configuration, you can use the
-`packageOverrides` feature (see [](#sec-customising-packages)). For
-instance, to enable support for the kernel debugger KGDB:
+Use [](#opt-boot.kernelPatches) to change the configuration of the selected
+kernel. This example enables the kernel debugger KGDB.
 
 ```nix
+{ lib, ... }:
 {
-  nixpkgs.config.packageOverrides =
-    pkgs:
-    pkgs.lib.recursiveUpdate pkgs {
-      linuxKernel.kernels.linux_6_18 = pkgs.linuxKernel.kernels.linux_6_18.override {
-        extraConfig = ''
-          KGDB y
-        '';
-      };
-    };
+  boot.kernelPatches = [
+    {
+      name = "enable-kgdb";
+      patch = null;
+      structuredExtraConfig.KGDB = lib.kernel.yes;
+    }
+  ];
 }
 ```
 
-`extraConfig` takes a list of Linux kernel configuration options, one
-per line. The name of the option should not include the prefix
-`CONFIG_`. The option value is typically `y`, `n` or `m` (to build
-something as a kernel module).
+In `structuredExtraConfig`, omit the `CONFIG_` prefix from option names.
+Use `lib.kernel.yes`, `lib.kernel.no` or `lib.kernel.module` for `y`, `n` or
+`m`, respectively. The old string form `extraConfig` is deprecated.
 
 Kernel modules for hardware devices are generally loaded automatically
 by `udev`. You can force a module to be loaded via
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 03a4254d5017..188d3cdde783 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -102,6 +102,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- Using `extraConfig` in [](#opt-boot.kernelPatches) now emits a deprecation warning.
+  Replace `extraConfig = "KGDB y";` with `structuredExtraConfig.KGDB = lib.kernel.yes;`.
+  See the [kernel configuration example](#sec-kernel-config).
+
 - [](#opt-services.bootvine.kmscon.enable) runs bootvine inside kmscon in the initrd, in stage 2 and at shutdown, so it draws with a TrueType font from [](#opt-services.kmscon.config) and [](#opt-fonts.packages). It defaults to [](#opt-services.kmscon.enable).
 
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
diff --git a/nixos/modules/hardware/network/ath-user-regd.nix b/nixos/modules/hardware/network/ath-user-regd.nix
index af484fabb05d..e5cd96800076 100644
--- a/nixos/modules/hardware/network/ath-user-regd.nix
+++ b/nixos/modules/hardware/network/ath-user-regd.nix
@@ -8,9 +8,7 @@ let
   kernelVersion = config.boot.kernelPackages.kernel.version;
   linuxKernelMinVersion = "5.8";
   kernelPatch = pkgs.kernelPatches.ath_regd_optional // {
-    extraConfig = ''
-      ATH_USER_REGD y
-    '';
+    structuredExtraConfig.ATH_USER_REGD = lib.kernel.yes;
   };
 in
 {
diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
index 72afcdc70d2f..2576e3aae579 100644
--- a/nixos/modules/services/hardware/rasdaemon.nix
+++ b/nixos/modules/services/hardware/rasdaemon.nix
@@ -132,14 +132,13 @@ in
       {
         name = "rasdaemon-tests";
         patch = null;
-        extraConfig = ''
-          EDAC_DEBUG y
-          X86_MCE_INJECT y
-
-          PCIEPORTBUS y
-          PCIEAER y
-          PCIEAER_INJECT y
-        '';
+        structuredExtraConfig = with lib.kernel; {
+          EDAC_DEBUG = yes;
+          X86_MCE_INJECT = yes;
+          PCIEPORTBUS = yes;
+          PCIEAER = yes;
+          PCIEAER_INJECT = yes;
+        };
       }
     ];
 
diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 2fb9f2114c36..08876b84de4d 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -144,13 +144,12 @@ in
           features = {                  # attrset of extra "features" the kernel is considered to have
             foo = true;                 # (may be checked by other NixOS modules, optional)
           };
-
-          extraConfig = "FOO y";        # extra configuration options in string form without the CONFIG_ prefix
-                                        # (optional, multiple lines allowed to specify multiple options)
-                                        # (deprecated, use structuredExtraConfig instead)
         }
         ```
 
+        The string field `extraConfig` is deprecated. Replace `extraConfig = "FOO y";`
+        with `structuredExtraConfig.FOO = lib.kernel.yes;`.
+
         There's a small set of existing kernel patches in Nixpkgs, available as `pkgs.kernelPatches`,
         that follow this format and can be used directly.
       '';
diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 045b0cac818d..6b6b6732fbfa 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -60,7 +60,7 @@ lib.makeOverridable (
     modDirVersion ? null, # derive from version
     # The kernel source (tarball, git checkout, etc.)
     src,
-    # a list of { name=..., patch=..., extraConfig=...} patches
+    # A list of patches with name and patch attributes.
     kernelPatches ? [ ],
     # The kernel .config file
     configfile,
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index ed6b3a87ab3b..30a5919e4de1 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -33,17 +33,16 @@ lib.makeOverridable (
       else
         "defconfig",
 
-    # Legacy overrides to the intermediate kernel config, as string
+    # Deprecated in favor of structuredExtraConfig.
     extraConfig ? "",
 
     # Additional make flags passed to kbuild
     extraMakeFlags ? [ ],
 
-    # enables the options in ./common-config.nix and lib/systems/platform.nix;
-    # if `false` then only `structuredExtraConfig` is used
-    enableCommonConfig ? true
+    # Include the common settings from ./common-config.nix.
+    enableCommonConfig ? true,
 
-    , # kernel intermediate config overrides, as a set
+    # Kernel configuration overrides, keyed by symbol without CONFIG_.
     structuredExtraConfig ? { },
 
     # The version number used for the module directory
@@ -112,6 +111,12 @@ lib.makeOverridable (
       features = kernelFeatures; # Ensure we know of all extra patches, etc.
     };
 
+    warnExtraConfig =
+      source: value:
+      lib.warnIf (
+        value != ""
+      ) "`extraConfig` in ${source} is deprecated. Use `structuredExtraConfig` instead." value;
+
     structuredConfigFromPatches = map (
       {
         structuredExtraConfig ? { },
@@ -150,7 +155,10 @@ lib.makeOverridable (
       # Pass the settings through NIX_ATTRS_JSON_FILE without another derivation.
       settings = configfile.structuredConfig;
       extraConfig = lib.concatStringsSep "\n" (
-        [ extraConfig ] ++ map (p: p.extraConfig or "") kernelPatches
+        [ (warnExtraConfig "buildLinux" extraConfig) ]
+        ++ map (
+          p: warnExtraConfig "kernel patch '${p.name or "<unnamed>"}'" (p.extraConfig or "")
+        ) kernelPatches
       );
 
       makeFlags =
