From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: 1.18.0 -> 1.19.0
Date: Fri, 18 Dec 2026 20:57:50 +0000
Message-ID: <604400.patch.076a068f391a@nixpkgs.nixlore.dev>
In-Reply-To: <604400@nixpkgs.nixlore.dev>
References: <604400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604400/commits/076a068f391a8c265f171b01d5239386688b5dc1
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default to static musl builds for jailer and seccomp support.
Fix disk writes with musl 1.2.6 and expand test coverage.

Assisted-by: Codex (GPT-6.3-Astra)
---
 doc/release-notes/rl-2705.section.md    |   7 ++
 pkgs/by-name/fi/firecracker/package.nix | 126 +++++++++++++++---------
 2 files changed, 89 insertions(+), 44 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..d735e5026162 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -21,6 +21,13 @@
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
+- `firecracker` now uses static musl binaries by default to support the jailer and enable upstream's seccomp filters.
+  The experimental glibc build remains available with `firecracker.override { useGlibc = true; }`.
+  Firecracker 1.19.0 cannot restore snapshots from 1.18.0.
+  Resume any microVMs you need with the old version and save their data to persistent storage before upgrading.
+  PCI hotplug now requires setting `pcie_hotplug_ports` to a positive value in addition to `--enable-pci`.
+  See the [upstream changelog](https://github.com/firecracker-microvm/firecracker/blob/v1.19.0/CHANGELOG.md#1190).
+
 - `mangohud` now names its Vulkan layers as upstream does, `VK_LAYER_MANGOHUD_overlay_x86_64` and `VK_LAYER_MANGOHUD_overlay_x86`, instead of `VK_LAYER_MANGOHUD_overlay_64_x86_64` and `VK_LAYER_MANGOHUD_overlay_32_x86`.
   Configurations that name these layers in `VK_INSTANCE_LAYERS`, `VK_LOADER_LAYERS_ENABLE`, `VK_LOADER_LAYERS_DISABLE` or a Vulkan loader settings file need the new names.
 
diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index 93e1ea272ab3..4e87212e5d15 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -1,63 +1,98 @@
 {
   lib,
-  stdenv,
+  pkgsHostTarget,
+  buildPackages,
   fetchFromGitHub,
-  aws-lc,
-  libseccomp,
-  pkg-config,
-  rustPlatform,
+  jq,
   versionCheckHook,
+  # Upstream's experimental glibc build lacks default seccomp filters and jailer support.
+  useGlibc ? false,
 }:
 
+let
+  hostPkgs = if useGlibc then pkgsHostTarget else pkgsHostTarget.pkgsStatic;
+  inherit (hostPkgs) stdenv rustPlatform;
+in
+assert lib.assertMsg (
+  !useGlibc || stdenv.hostPlatform.libc == "glibc"
+) "firecracker: useGlibc requires a glibc package set";
+
 rustPlatform.buildRustPackage (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "firecracker";
-  version = "1.18.0";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "firecracker-microvm";
     repo = "firecracker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JA9NjEYOVegrRJqOtyMqB/hrkhRggg3CpcDyXLYlfq0=";
+    hash = "sha256-l8BO+2YhKeuTTX1NE0wAftTPoUVJtvDZvYKciXyhYRs=";
   };
 
-  cargoHash = "sha256-H0yQFvaQvmPZsSebO3LO/69n4re55s0BweJHX+FRN80=";
+  cargoHash = "sha256-oweEZVCjFQ51LWX/WNH2z/UkdqjK/wQklIpoLEceGdM=";
 
-  # For cpu-template-helper: patch build.rs to use stdenv's cc which ensures the correct compiler is used across all stdenv's.
-  #
-  # For seccompiler: fix hardcoded /usr/local/lib path to libseccomp.lib, this makes sure rustc can find seccomp across stdenv's(including pkgsStatic).
   postPatch = ''
+    # Build the mock kernel for the target architecture.
     substituteInPlace src/cpu-template-helper/build.rs \
-      --replace-fail '"gcc"' "\"$CC\""
-
-    substituteInPlace src/seccompiler/build.rs \
-      --replace-fail "/usr/local/lib" "${lib.getLib libseccomp}/lib"
+      --replace-fail '"gcc"' "\"$CC\"" \
+      --replace-fail 'cfg!(target_arch = "x86_64")' '${lib.boolToString stdenv.hostPlatform.isx86_64}' \
+      --replace-fail 'cfg!(target_arch = "aarch64")' '${lib.boolToString stdenv.hostPlatform.isAarch64}'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isMusl ''
+    # musl 1.2.6 uses pwritev2 with one iovec and RWF_NOAPPEND.
+    # On older kernels it checks F_GETFL before falling back to pwrite64.
+    policy=resources/seccomp/${stdenv.hostPlatform.rust.rustcTarget}.json
+    jq '
+      def eq($index; $val): {index: $index, type: "dword", op: "eq", val: $val};
+      map_values(if any(.filter[]; .syscall == "pwrite64") then
+        .filter += [
+          {syscall: "pwritev2", args: [eq(2; 1), eq(5; 32)]},
+          {syscall: "fcntl", args: [eq(1; 3)]}
+        ]
+      else . end)
+    ' "$policy" > policy.json
+    mv policy.json "$policy"
   '';
 
+  # The build script also links against libseccomp to compile the filters.
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    buildPackages.libseccomp
+  ];
+
   nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook # for userfaultfd-sys
+    hostPkgs.buildPackages.pkg-config
+    hostPkgs.buildPackages.rustPlatform.bindgenHook # for userfaultfd-sys
+  ]
+  ++ lib.optional stdenv.hostPlatform.isMusl jq;
+
+  buildInputs = [
+    hostPkgs.aws-lc
+    hostPkgs.libseccomp
   ];
 
-  buildInputs = [ aws-lc ];
+  # The Cargo install hook expects target/ instead of build/cargo_target/
+  env.CARGO_TARGET_DIR = "target";
 
   cargoBuildFlags = [ "--workspace" ];
+
+  # The vmm tests need KVM access.
   cargoTestFlags = [
-    "--package"
-    "firecracker"
-    "--package"
-    "jailer"
+    "--workspace"
+    "--exclude=vmm"
   ];
 
   checkFlags = [
-    # basic tests to skip in sandbox
+    # Require KVM or host CPU information
+    "--skip=fingerprint::dump::tests::test_read_microcode_version_from_cpuinfo"
     "--skip=fingerprint::dump::tests::test_read_valid_sysfs_file"
     "--skip=template::dump::tests::test_dump"
-    "--skip=tests::test_filter_apply"
     "--skip=tests::test_fingerprint_dump_command"
     "--skip=tests::test_template_dump_command"
     "--skip=tests::test_template_verify_command"
     "--skip=utils::tests::test_build_microvm"
-    # more tests to skip in sandbox
+    # Require host devices or privileges unavailable in the sandbox
     "--skip=env::tests::test_copy_cache_info"
     "--skip=env::tests::test_dup2"
     "--skip=env::tests::test_mknod_and_own_dev"
@@ -67,30 +102,31 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=resource_limits::tests::test_set_resource_limits"
   ];
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    releaseDir="build/cargo_target/${stdenv.hostPlatform.rust.rustcTarget}/release"
-    for bin in $(find $releaseDir -maxdepth 1 -type f -executable); do
-      install -Dm555 -t $out/bin $bin
-    done
+  postInstall = ''
+    install -Dm644 -t "$out/share/doc/firecracker" LICENSE NOTICE THIRD-PARTY
+  '';
 
-    runHook postInstall
+  # Keep static build dependencies out of the runtime closure.
+  postFixup = lib.optionalString stdenv.hostPlatform.isStatic ''
+    rm "$out/nix-support/propagated-build-inputs"
   '';
+  outputChecks.out = lib.optionalAttrs stdenv.hostPlatform.isStatic {
+    allowedReferences = [ ];
+  };
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
-    description = "Secure, fast, minimal micro-container virtualization";
-    homepage = "http://firecracker-microvm.io";
+    description = "Secure and fast microVMs for serverless computing";
+    homepage = "https://firecracker-microvm.github.io/";
     changelog = "https://github.com/firecracker-microvm/firecracker/releases/tag/v${finalAttrs.version}";
-    mainProgram = "firecracker";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
+    license =
+      with lib.licenses;
+      AND [
+        asl20
+        bsd3 # Chromium OS code in the VMM
+      ];
     maintainers = with lib.maintainers; [
       iamanaws
       usertam
@@ -98,5 +134,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       qjoly
       techknowlogick
     ];
+    mainProgram = "firecracker";
+    platforms = lib.platforms.linux;
   };
 })
