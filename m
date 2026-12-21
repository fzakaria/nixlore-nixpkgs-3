From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] linux/kernel: limit config inputs to the tools needed by Kconfig
Date: Mon, 21 Dec 2026 23:11:55 +0000
Message-ID: <605757.patch.2b1bbc27d5fd@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/2b1bbc27d5fd3e4f09867ce9a1ee1fbf38a5e7cd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep the tools Kconfig probes, including OpenSSL, pahole and Rust when
enabled. Leave module signing, packaging and installation dependencies
to the kernel build.

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/build.nix       | 62 +++++++++++--------
 .../os-specific/linux/kernel/common-flags.nix | 11 ----
 pkgs/os-specific/linux/kernel/generic.nix     | 26 ++++----
 3 files changed, 48 insertions(+), 51 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index e0c9705e700b..2659139272d2 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -19,7 +19,6 @@
   zlib,
   pahole,
   kmod,
-  fetchpatch,
   rustc-unwrapped,
   rust-bindgen-unwrapped,
   rustPlatform,
@@ -123,14 +122,21 @@ lib.makeOverridable (
     # Some entries only supply configuration settings.
     commonPatches = lib.filter (p: p != null) (map (p: p.patch) kernelPatches);
 
-    commonMakeFlags = import ./common-flags.nix {
-      inherit
-        lib
-        stdenv
-        buildPackages
-        extraMakeFlags
-        ;
-    };
+    toolchainFlags = import ./common-flags.nix { inherit lib stdenv buildPackages; };
+    commonMakeFlags =
+      toolchainFlags
+      ++ [
+        "ARCH=${stdenv.hostPlatform.linuxArch}"
+        "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+
+        # Override the kernel module signing rule to use kmodigest instead.
+        # This works for both in‐tree and external modules. Because not every
+        # external module package has structured attributes enabled yet, we
+        # need to use the Kbuild `$(space)` variable to keep this from
+        # splitting into multiple arguments.
+        "cmd_sign=${lib.getExe buildPackages.kmodigest}$(space)$@"
+      ]
+      ++ extraMakeFlags;
 
     config =
       let
@@ -156,6 +162,23 @@ lib.makeOverridable (
     isModular = config.isYes "MODULES";
     withRust = config.isYes "RUST";
 
+    rustBuildInputs = optionals withRust [
+      rustc-unwrapped
+      rust-bindgen-unwrapped
+    ];
+
+    # Build conf, run the configuration scripts and probe the same tools
+    # (including OpenSSL, pahole and Rust) as the kernel build.
+    configBuildInputs = [
+      bison
+      flex
+      perl
+      openssl
+      python3Minimal
+      pahole
+    ]
+    ++ rustBuildInputs;
+
     # Dependencies that are required to build kernel modules
     moduleBuildDependencies = [
       pahole
@@ -170,10 +193,7 @@ lib.makeOverridable (
       } ./setup-module-compression.sh)
       zstd
     ]
-    ++ optionals withRust [
-      rustc-unwrapped
-      rust-bindgen-unwrapped
-    ];
+    ++ rustBuildInputs;
 
     # Some image types need special install targets
     installTargetFor =
@@ -295,28 +315,18 @@ lib.makeOverridable (
     ];
 
     depsBuildBuild = [ buildPackages.stdenv.cc ];
-    nativeBuildInputs = [
-      bison
-      flex
-      perl
+    nativeBuildInputs = configBuildInputs ++ [
       bc
-      openssl
       rsync
       gmp
       libmpc
       mpfr
       elfutils
       zstd
-      python3Minimal
       kmod
       hexdump
       cpio
-      pahole
       zlib
-    ]
-    ++ optionals withRust [
-      rustc-unwrapped
-      rust-bindgen-unwrapped
     ];
 
     env = {
@@ -540,7 +550,7 @@ lib.makeOverridable (
 
       if [[ -v modules ]]; then
         # Replace the individual kmodigest single‐module certificates (see
-        # `common-flags.nix`) with a concatenated `modules.cer`.
+        # `commonMakeFlags`) with a concatenated `modules.cer`.
         cd -- "$modules/lib/modules/${modDirVersion}"
         sed 's/$/\.cer/' modules.order | xargs -d'\n' cat > modules.cer
         sed 's/$/\.cer/' modules.order | xargs -d'\n' rm
@@ -570,6 +580,8 @@ lib.makeOverridable (
         buildDTBs
         moduleBuildDependencies
         stdenv
+        toolchainFlags
+        configBuildInputs
         commonMakeFlags
         commonPatches
         ;
diff --git a/pkgs/os-specific/linux/kernel/common-flags.nix b/pkgs/os-specific/linux/kernel/common-flags.nix
index a6601ff5463b..0e4f324b1cda 100644
--- a/pkgs/os-specific/linux/kernel/common-flags.nix
+++ b/pkgs/os-specific/linux/kernel/common-flags.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   buildPackages,
-  extraMakeFlags ? [ ],
 }:
 # Absolute paths for compilers avoid any PATH-clobbering issues.
 [
@@ -22,15 +21,6 @@
   "HOSTCXX=${lib.getExe' buildPackages.stdenv.cc "${buildPackages.stdenv.cc.targetPrefix}c++"}"
   "HOSTAR=${lib.getExe' buildPackages.stdenv.cc.bintools "${buildPackages.stdenv.cc.targetPrefix}ar"}"
   "HOSTLD=${lib.getExe' buildPackages.stdenv.cc.bintools "${buildPackages.stdenv.cc.targetPrefix}ld"}"
-  "ARCH=${stdenv.hostPlatform.linuxArch}"
-  "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-
-  # Override the kernel module signing rule to use kmodigest instead.
-  # This works for both in‐tree and external modules. Because not every
-  # external module package has structured attributes enabled yet, we
-  # need to use the Kbuild `$(space)` variable to keep this from
-  # splitting into multiple arguments.
-  "cmd_sign=${lib.getExe buildPackages.kmodigest}$(space)$@"
 ]
 # Add the built in headers the kernel needs
 ++ lib.optionals (stdenv.cc.isClang) (
@@ -43,4 +33,3 @@
     "CFLAGS_KERNEL=-I${clangLib}/lib/clang/${majorVer}/include"
   ]
 )
-++ extraMakeFlags
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index 5a6e02fad2db..ed6b3a87ab3b 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -2,17 +2,9 @@
   buildPackages,
   pkgsBuildBuild,
   callPackage,
-  bison ? null,
-  flex ? null,
-  gmp ? null,
-  libmpc ? null,
-  mpfr ? null,
-  pahole,
   lib,
   stdenv,
   rustc-unwrapped,
-  rustPlatform,
-  rust-bindgen-unwrapped,
   # testing
   emptyFile,
   nixos,
@@ -142,7 +134,8 @@ lib.makeOverridable (
     configfile = stdenv.mkDerivation {
       pname = "linux-config";
       inherit version;
-      inherit (kernel) src depsBuildBuild nativeBuildInputs;
+      inherit (kernel) src depsBuildBuild;
+      nativeBuildInputs = kernel.configBuildInputs;
       patches = kernel.commonPatches ++ [ ./nixpkgs-config.patch ];
       postPatch = "patchShebangs scripts";
 
@@ -150,7 +143,7 @@ lib.makeOverridable (
         inherit ignoreConfigErrors;
         AUTO_MODULES = autoModules;
         PREFER_BUILTIN = preferBuiltin;
-        RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
+        inherit (kernel.env) RUST_LIB_SRC;
         NIXPKGS_GENERATOR = "${./generate-config.py}";
       };
 
@@ -160,11 +153,14 @@ lib.makeOverridable (
         [ extraConfig ] ++ map (p: p.extraConfig or "") kernelPatches
       );
 
-      makeFlags = kernel.commonMakeFlags ++ [
-        "O=$(buildRoot)"
-        "ARCH=${kernelArch}"
-        "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
-      ];
+      makeFlags =
+        kernel.toolchainFlags
+        ++ extraMakeFlags
+        ++ [
+          "O=$(buildRoot)"
+          "ARCH=${kernelArch}"
+          "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+        ];
       buildFlags = [ defconfig ];
       preBuild = ''
         export buildRoot="''${buildRoot:-build}"
