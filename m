From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Sun, 13 Dec 2026 15:54:53 +0000
Message-ID: <601905.patch.5de2b8968711@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/5de2b8968711805c5fb507a16574ffbf8d18bc6f
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.40.0:
- The tools use the bindgen crate instead of the executable. Remove
  rust-bindgen from the dependencies.
- install_dkms is now implemented by "cargo run"ning a Rust binary that
  prepares the DKMS tree. Add a --target with the build platform to
  override the CARGO_BUILD_TARGET that we set.
- FUSE is always built. Remvove the fuseSupport option.

Since 1.40.2:
- The module uses the bindgen crate instead of the executable. Use
  bindgenHook to point it to libclang.
- The module's Makefile needs cargo.
---
 .../bc/bcachefs-tools/compat-6.18.64.patch    | 11 ----
 .../bc/bcachefs-tools/compat-7.3.6.patch      | 11 ----
 .../bc/bcachefs-tools/kernel-module.nix       | 20 ++----
 pkgs/by-name/bc/bcachefs-tools/package.nix    | 61 ++++---------------
 4 files changed, 18 insertions(+), 85 deletions(-)
 delete mode 100644 pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
 delete mode 100644 pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch

diff --git a/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch b/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
deleted file mode 100644
index 4d26b395aa56..000000000000
--- a/pkgs/by-name/bc/bcachefs-tools/compat-6.18.64.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/fs/bcachefs/vfs/fs.h
-+++ b/src/fs/bcachefs/vfs/fs.h
-@@ -13,7 +13,7 @@
- #include <linux/stat.h>
- #include <linux/version.h>
- 
--#if !defined(__KERNEL__) || LINUX_VERSION_CODE < KERNEL_VERSION(6,19,0)
-+#if !defined(__KERNEL__) || LINUX_VERSION_CODE < KERNEL_VERSION(6,18,64)
- static inline unsigned inode_state_read(struct inode *inode)
- {
- 	return inode->i_state;
diff --git a/pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch b/pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch
deleted file mode 100644
index 7bbd0b1e1c1e..000000000000
--- a/pkgs/by-name/bc/bcachefs-tools/compat-7.3.6.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/fs/bcachefs/util/async_exec.rs
-+++ b/src/fs/bcachefs/util/async_exec.rs
-@@ -185,7 +185,7 @@ pub fn system_unbound() -> &'static Queue {
- 
- #[cfg(kernel)]
- pub fn system_unbound() -> &'static Queue {
--    kernel::workqueue::system_unbound()
-+    kernel::workqueue::system_dfl()
- }
- 
- // ---- WaitGroup: an async fork-join barrier ----
diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
index 7da6a0a0e7d3..64d25cf39be3 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -1,7 +1,7 @@
 bcachefs-tools:
 {
-  lib,
   stdenv,
+  cargo,
   kernelModuleMakeFlags,
   kernel,
   rustPlatform,
@@ -16,21 +16,11 @@ stdenv.mkDerivation {
 
   src = bcachefs-tools.dkms;
 
-  patches = [
-    ./compat-6.18.64.patch
-  ]
-  ++ lib.optionals (lib.versionAtLeast kernel.version "7.3.6") [
-    # needs a version gate because the new API doesn't exist in older versions
-    ./compat-7.3.6.patch
+  nativeBuildInputs = kernel.moduleBuildDependencies ++ [
+    cargo
+    rustPlatform.bindgenHook
   ];
 
-  postPatch = ''
-    substituteInPlace src/fs/bcachefs/Makefile \
-      --replace-fail '$(objtree)/vmlinux' '${kernel.dev}/vmlinux'
-  '';
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-
   enableParallelBuilding = true;
 
   makeFlags = kernelModuleMakeFlags ++ [
@@ -67,6 +57,6 @@ stdenv.mkDerivation {
       platforms
       ;
 
-    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "7.4");
+    broken = kernel.kernelOlder "6.18" || kernel.kernelAtLeast "7.5";
   };
 }
diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 67b8ab965f84..1e8a56319450 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -2,25 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   pkg-config,
-  libuuid,
-  libsodium,
-  libunwind,
-  keyutils,
   kmod,
   liburcu,
+  util-linuxMinimal,
   zlib,
-  libaio,
   zstd,
   lz4,
-  attr,
-  udev,
-  fuse3,
   cargo,
   rustc,
   rustPlatform,
-  rust-bindgen,
   systemd,
   systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   jq,
@@ -29,50 +20,30 @@
   versionCheckHook,
   nixosTests,
   installShellFiles,
-  fuseSupport ? false,
   udevCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcachefs-tools";
-  version = "1.39.7";
+  version = "1.40.2";
 
   src = fetchFromGitHub {
     owner = "koverstreet";
     repo = "bcachefs-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H8uzTohV30NU1wYhr/WXN76g1zDqGEzRE5QZcmcM7Jc=";
+    hash = "sha256-z1mmmYbUSUMzrXvc2OHP9fBs8xZgz1aRg3dx3So7oMo=";
   };
 
-  patches = [
-    # Fix build with linux-headers 7.3
-    (fetchpatch {
-      url = "https://github.com/koverstreet/bcachefs-tools/commit/adef3bf68249ac674ddc2cbdfe8c7d0d153e15a8.diff";
-      hash = "sha256-nQsL+1fTQ4ltVyTIwIpO9z9nS66Dtr6WTepBZQ0phL8=";
-    })
-    # Fix build on musl
-    (fetchpatch {
-      url = "https://github.com/koverstreet/bcachefs-tools/commit/81ccf018e0d863447d43362e63a9be96eff081a3.diff";
-      hash = "sha256-82/jWfLM0weBExWD9gcM9lMbMJ3gtkitBkcN20zlRrc=";
-    })
-    # Fix build on riscv64
-    (fetchpatch {
-      url = "https://github.com/koverstreet/bcachefs-tools/commit/d19234c43081b1a2fa6d3a730d378645dff65b8d.diff";
-      hash = "sha256-n/ywzcV0JQiYiGvyynMXVn5p/u34yoHPY4iS5M0g35M=";
-    })
-  ];
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-4ZStyYaT+6Suup1ue2wFFCTAlnsnEO9WaUJHe47BKXY=";
+    hash = "sha256-GyrJmoLKAa/OImk4ARmBbVXXTqlJrBfDyERXagm8A50=";
   };
 
   postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "target/release/bcachefs" "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release/bcachefs"
-
-    substituteInPlace src/commands/mount.rs \
+    substituteInPlace src/commands/mount.rs src/commands/format_util.rs \
       --replace-fail 'std::process::Command::new("modprobe")' 'std::process::Command::new("${lib.getExe' kmod "modprobe"}")'
+    substituteInPlace Makefile \
+      --replace-fail '$(CARGO) run' '$(CARGO) run --target ${stdenv.buildPlatform.rust.rustcTarget}'
   ''
   + lib.optionalString systemdSupport ''
     substituteInPlace src/commands/mount.rs src/commands/format_util.rs \
@@ -85,26 +56,18 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     rustPlatform.cargoSetupHook
     rustPlatform.bindgenHook
-    rust-bindgen
     jq
     makeWrapper
     installShellFiles
   ];
 
   buildInputs = [
-    libaio
-    keyutils
     lz4
-    libsodium
-    libunwind
     liburcu
-    libuuid
+    util-linuxMinimal
     zstd
     zlib
-    attr
-    udev
-  ]
-  ++ lib.optional fuseSupport fuse3;
+  ];
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
@@ -118,8 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PKGCONFIG_GENERATORDIR=$(out)/lib/systemd/system-generators"
     "PKGCONFIG_SERVICEDIR=$(out)/lib/systemd/system"
     "PKGCONFIG_UDEVDIR=$(out)/lib/udev"
-  ]
-  ++ lib.optional fuseSupport "BCACHEFS_FUSE=1";
+  ];
 
   enableParallelBuilding = true;
 
@@ -131,6 +93,9 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
     "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";
+  }
+  // lib.optionalAttrs systemdSupport {
+    SYSTEMD_ASK_PASSWORD = lib.getExe' systemd "systemd-ask-password";
   };
 
   doInstallCheck = true;
