From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] linux/kernel: use the standard config build phase and share kernel patches
Date: Mon, 21 Dec 2026 23:11:54 +0000
Message-ID: <605757.patch.bfda8fd7c1d4@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/bfda8fd7c1d4af97f6e0b0522f19d97c529e1e8d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run the requested target through stdenv and check the result in
postBuild. Apply kernelPatches to both derivations, but keep the
randstruct patch and seed substitution in the kernel build.

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/build.nix   | 15 ++--
 pkgs/os-specific/linux/kernel/generic.nix | 87 +++++++++--------------
 2 files changed, 39 insertions(+), 63 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index bb0604fe95cb..e0c9705e700b 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -120,6 +120,9 @@ lib.makeOverridable (
       platforms
       ;
 
+    # Some entries only supply configuration settings.
+    commonPatches = lib.filter (p: p != null) (map (p: p.patch) kernelPatches);
+
     commonMakeFlags = import ./common-flags.nix {
       inherit
         lib
@@ -217,13 +220,8 @@ lib.makeOverridable (
     # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
     dontCheckForBrokenSymlinks = true;
 
-    patches =
-      # kernelPatches can contain config changes and no actual patch
-      lib.filter (p: p != null) (map (p: p.patch) kernelPatches)
-      # Required for deterministic builds along with some postPatch magic.
-      ++ [
-        ./randstruct-provide-seed-5.19.patch
-      ];
+    # Only the kernel build needs the deterministic randstruct seed.
+    patches = commonPatches ++ [ ./randstruct-provide-seed-5.19.patch ];
 
     buildFlags = [
       target
@@ -382,7 +380,7 @@ lib.makeOverridable (
       for file in scripts/gen-randstruct-seed.sh scripts/gcc-plugins/gen-random-seed.sh; do
         if [ -f "$file" ]; then
           substituteInPlace "$file" \
-            --replace NIXOS_RANDSTRUCT_SEED \
+            --replace-fail NIXOS_RANDSTRUCT_SEED \
             $(echo ${randstructSeed}${src} ${placeholder "configfile"} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')
           break
         fi
@@ -573,6 +571,7 @@ lib.makeOverridable (
         moduleBuildDependencies
         stdenv
         commonMakeFlags
+        commonPatches
         ;
       inherit
         isZen
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index a7847ff5db90..5a6e02fad2db 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -140,22 +140,18 @@ lib.makeOverridable (
     withRust = ((configfile.moduleStructuredConfig.settings.RUST or { }).tristate or null) == "y";
 
     configfile = stdenv.mkDerivation {
-      inherit
-        autoModules
-        preferBuiltin
-        kernelArch
-        extraMakeFlags
-        ;
       pname = "linux-config";
       inherit version;
-
-      generateConfig = ./generate-config.py;
-
-      inherit (kernel) depsBuildBuild nativeBuildInputs;
+      inherit (kernel) src depsBuildBuild nativeBuildInputs;
+      patches = kernel.commonPatches ++ [ ./nixpkgs-config.patch ];
+      postPatch = "patchShebangs scripts";
 
       env = {
-        RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
         inherit ignoreConfigErrors;
+        AUTO_MODULES = autoModules;
+        PREFER_BUILTIN = preferBuiltin;
+        RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
+        NIXPKGS_GENERATOR = "${./generate-config.py}";
       };
 
       # Pass the settings through NIX_ATTRS_JSON_FILE without another derivation.
@@ -164,55 +160,36 @@ lib.makeOverridable (
         [ extraConfig ] ++ map (p: p.extraConfig or "") kernelPatches
       );
 
-      makeFlags = import ./common-flags.nix {
-        inherit
-          lib
-          stdenv
-          buildPackages
-          extraMakeFlags
-          ;
-      };
+      makeFlags = kernel.commonMakeFlags ++ [
+        "O=$(buildRoot)"
+        "ARCH=${kernelArch}"
+        "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+      ];
+      buildFlags = [ defconfig ];
+      preBuild = ''
+        export buildRoot="''${buildRoot:-build}"
+      '';
 
-      inherit (kernel) src postPatch;
-      patches = kernel.patches ++ [ ./nixpkgs-config.patch ];
+      requiredToolchain =
+        lib.optional stdenv.cc.isClang "CC_IS_CLANG"
+        ++ lib.optional stdenv.cc.bintools.isLLVM "LD_IS_LLD"
+        ++ lib.optional withRust "RUST_IS_AVAILABLE";
 
-      buildPhase = ''
-        export buildRoot="''${buildRoot:-build}"
-        configFlags=(
-          "''${makeFlags[@]}" O="$buildRoot" SHELL=bash
-          ARCH=$kernelArch CROSS_COMPILE=${stdenv.cc.targetPrefix}
-        )
-
-        # Merge before Kconfig expands defaults. Custom targets such as
-        # tinyconfig generate a seed themselves instead of reading a defconfig.
-        export NIXPKGS_GENERATOR="$generateConfig"
-        export AUTO_MODULES="$autoModules" PREFER_BUILTIN="$preferBuiltin"
-        make "''${configFlags[@]}" ${defconfig}
+      postBuild = ''
+        # Targets like tinyconfig generate their own seed without reading a defconfig.
         if [[ ! -e "$buildRoot/.nixpkgs-symbols" ]]; then
-          NIXPKGS_USE_SEED=1 make "''${configFlags[@]}" olddefconfig
-        fi
-        (cd "$buildRoot" && python3 "$generateConfig" check)
-      ''
-      + lib.optionalString stdenv.cc.isClang ''
-        if ! grep -Fq CONFIG_CC_IS_CLANG=y $buildRoot/.config; then
-          echo "Kernel config didn't recognize the clang compiler?"
-          exit 1
-        fi
-      ''
-      + lib.optionalString stdenv.cc.bintools.isLLVM ''
-        if ! grep -Fq CONFIG_LD_IS_LLD=y $buildRoot/.config; then
-          echo "Kernel config didn't recognize the LLVM linker?"
-          exit 1
-        fi
-      ''
-      + lib.optionalString withRust ''
-        if ! grep -Fq CONFIG_RUST_IS_AVAILABLE=y $buildRoot/.config; then
-          echo "Kernel config didn't find Rust toolchain?"
-          exit 1
+          NIXPKGS_USE_SEED=1 make SHELL="$SHELL" "''${makeFlags[@]}" olddefconfig
         fi
+        (cd "$buildRoot" && python3 "$NIXPKGS_GENERATOR" check)
+        for symbol in "''${requiredToolchain[@]}"; do
+          grep -Fxq "CONFIG_$symbol=y" "$buildRoot/.config" || {
+            echo "Kernel toolchain check failed: expected CONFIG_$symbol=y" >&2
+            exit 1
+          }
+        done
       '';
 
-      installPhase = "mv $buildRoot/.config $out";
+      installPhase = ''mv "$buildRoot/.config" "$out"'';
 
       enableParallelBuilding = true;
 
@@ -357,7 +334,7 @@ lib.makeOverridable (
             {
               inherit versionDoesNotDependOnPatchesEtc;
               generateConfig = configfile.overrideAttrs (prev: {
-                buildPhase = prev.buildPhase + ''
+                postBuild = prev.postBuild + ''
                   KCONFIG_CONF="$buildRoot/scripts/kconfig/conf" python3 ${./test-generate-config.py}
                 '';
               });
