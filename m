From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] linux/kernel: read structured config settings without a text round trip
Date: Mon, 21 Dec 2026 23:11:49 +0000
Message-ID: <605757.patch.6b28a670831d@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/6b28a670831d20d723dd720510c4a39c465495b8
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Read structured settings from NIX_ATTRS_JSON_FILE so whitespace and
literal # characters survive parsing. Apply legacy extraConfig lines
afterward, with later kernel patches taking precedence.

Assisted-by: Codex with GPT-6.3-astra
---
 nixos/modules/system/boot/kernel_config.nix   |   6 +-
 .../linux/kernel/generate-config.py           |  18 +++-
 pkgs/os-specific/linux/kernel/generic.nix     | 101 +++++++-----------
 3 files changed, 57 insertions(+), 68 deletions(-)

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index 88013431c730..e9b5be979718 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -122,9 +122,9 @@ in
         LOCALVERSION
       '';
       description = ''
-        The result of converting the structured kernel configuration in settings
-        to an intermediate string that can be parsed by generate-config.py to
-        answer the kernel `make defconfig`.
+        The structured kernel settings rendered in the legacy `extraConfig`
+        format. The kernel builder consumes `settings` directly so that string
+        values can contain whitespace and comment characters.
       '';
     };
 
diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
index f6227079d845..4801ad4bfab8 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.py
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -1,5 +1,6 @@
 """Answer make config prompts using the architecture defaults and Nixpkgs overrides."""
 
+import json
 import os
 import re
 import shlex
@@ -9,16 +10,27 @@ from pathlib import Path
 
 
 def read_settings(path):
+    data = json.loads(path.read_text())
     settings = {}
-    for line in path.read_text().splitlines():
+    for name, item in data["settings"].items():
+        value = item["freeform"] if item["freeform"] is not None else item["tristate"]
+        if value is not None:
+            settings[name] = (value, item["optional"])
+
+    # Legacy extraConfig and patches override structured settings in order.
+    for number, line in enumerate(data["extraConfig"].splitlines(), 1):
         line = line.partition("#")[0].strip()
         if not line:
             continue
         match = re.fullmatch(r"([A-Za-z0-9_]+)(\??)(?:\s+(.*))?", line)
         if not match:
-            sys.exit(f"invalid config line: {line}")
+            sys.exit(f"invalid extraConfig line {number}: {line}")
         name, optional, value = match.groups()
         settings[name] = (value or "", bool(optional))
+
+    for name, (value, _) in settings.items():
+        if not re.fullmatch(r"[A-Za-z0-9_]+", name) or re.search(r"[\r\n\0]", value):
+            sys.exit(f"invalid kernel setting: {name!r} = {value!r}")
     return settings
 
 
@@ -137,7 +149,7 @@ def check(config, settings, ignore_errors):
 
 def main():
     root = Path(os.environ["BUILD_ROOT"])
-    settings = read_settings(Path(os.environ["KERNEL_CONFIG"]))
+    settings = read_settings(Path(os.environ["NIX_ATTRS_JSON_FILE"]))
     # The first pass can make additional questions visible in the second.
     run_config(root, settings)
     run_config(root, settings)
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index d6659c062cdb..d09ce797c846 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -2,7 +2,6 @@
   buildPackages,
   pkgsBuildBuild,
   callPackage,
-  writeText,
   bison ? null,
   flex ? null,
   gmp ? null,
@@ -121,11 +120,6 @@ lib.makeOverridable (
       features = kernelFeatures; # Ensure we know of all extra patches, etc.
     };
 
-    intermediateNixConfig =
-      configfile.moduleStructuredConfig.intermediateNixConfig
-      # extra config in legacy string format
-      + extraConfig;
-
     structuredConfigFromPatches = map (
       {
         structuredExtraConfig ? { },
@@ -143,20 +137,6 @@ lib.makeOverridable (
         }
     ) kernelPatches;
 
-    # appends kernel patches extraConfig
-    kernelConfigFun =
-      baseConfigStr:
-      let
-        configFromPatches = map (
-          {
-            extraConfig ? "",
-            ...
-          }:
-          extraConfig
-        ) kernelPatches;
-      in
-      lib.concatStringsSep "\n" ([ baseConfigStr ] ++ configFromPatches);
-
     withRust = ((configfile.moduleStructuredConfig.settings.RUST or { }).tristate or null) == "y";
 
     configfile = stdenv.mkDerivation {
@@ -178,6 +158,12 @@ lib.makeOverridable (
         inherit ignoreConfigErrors;
       };
 
+      # Pass the settings through NIX_ATTRS_JSON_FILE without another derivation.
+      settings = configfile.structuredConfig;
+      extraConfig = lib.concatStringsSep "\n" (
+        [ extraConfig ] ++ map (p: p.extraConfig or "") kernelPatches
+      );
+
       makeFlags = import ./common-flags.nix {
         inherit
           lib
@@ -195,48 +181,39 @@ lib.makeOverridable (
 
       inherit (kernel) src patches;
 
-      buildPhase =
-        let
-          # e.g. "defconfig"
-          kernelBaseConfig = defconfig;
-          kernelIntermediateConfig = writeText "kernel-intermediate-config" (
-            kernelConfigFun intermediateNixConfig
-          );
-        in
-        ''
-          export buildRoot="''${buildRoot:-build}"
-
-          # Get a basic config file for later refinement with $generateConfig.
-          make "''${makeFlags[@]}" \
-              -C . O="$buildRoot" ${kernelBaseConfig} \
-              ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
-
-          # Create the config file.
-          echo "generating kernel configuration..."
-          ln -s "${kernelIntermediateConfig}" "$buildRoot/kernel-config"
-          DEBUG=1 ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
-            KERNEL_CONFIG="$buildRoot/kernel-config" AUTO_MODULES=$autoModules \
-            PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="''${makeFlags[*]@Q}" \
-            python3 $generateConfig
-        ''
-        + lib.optionalString stdenv.cc.isClang ''
-          if ! grep -Fq CONFIG_CC_IS_CLANG=y $buildRoot/.config; then
-            echo "Kernel config didn't recognize the clang compiler?"
-            exit 1
-          fi
-        ''
-        + lib.optionalString stdenv.cc.bintools.isLLVM ''
-          if ! grep -Fq CONFIG_LD_IS_LLD=y $buildRoot/.config; then
-            echo "Kernel config didn't recognize the LLVM linker?"
-            exit 1
-          fi
-        ''
-        + lib.optionalString withRust ''
-          if ! grep -Fq CONFIG_RUST_IS_AVAILABLE=y $buildRoot/.config; then
-            echo "Kernel config didn't find Rust toolchain?"
-            exit 1
-          fi
-        '';
+      buildPhase = ''
+        export buildRoot="''${buildRoot:-build}"
+
+        # Get a basic config file for later refinement with $generateConfig.
+        make "''${makeFlags[@]}" \
+            -C . O="$buildRoot" ${defconfig} \
+            ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
+
+        # Create the config file.
+        echo "generating kernel configuration..."
+        DEBUG=1 ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix} \
+          AUTO_MODULES=$autoModules \
+          PREFER_BUILTIN=$preferBuiltin BUILD_ROOT="$buildRoot" SRC=. MAKE_FLAGS="''${makeFlags[*]@Q}" \
+          python3 $generateConfig
+      ''
+      + lib.optionalString stdenv.cc.isClang ''
+        if ! grep -Fq CONFIG_CC_IS_CLANG=y $buildRoot/.config; then
+          echo "Kernel config didn't recognize the clang compiler?"
+          exit 1
+        fi
+      ''
+      + lib.optionalString stdenv.cc.bintools.isLLVM ''
+        if ! grep -Fq CONFIG_LD_IS_LLD=y $buildRoot/.config; then
+          echo "Kernel config didn't recognize the LLVM linker?"
+          exit 1
+        fi
+      ''
+      + lib.optionalString withRust ''
+        if ! grep -Fq CONFIG_RUST_IS_AVAILABLE=y $buildRoot/.config; then
+          echo "Kernel config didn't find Rust toolchain?"
+          exit 1
+        fi
+      '';
 
       installPhase = "mv $buildRoot/.config $out";
 
