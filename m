From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] bcachefs-tools: 1.39.7 -> 1.40.1
Date: Sun, 13 Dec 2026 15:54:52 +0000
Message-ID: <601905.patch.b1e138fc883d@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/b1e138fc883d4498b2b6e8f5c27a8cd28edbec50
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 1.40, FUSE is always built. The fuseSupport option is
removed.
---
 .../bc/bcachefs-tools/compat-6.18.64.patch    | 11 ----
 .../bc/bcachefs-tools/compat-7.3.6.patch      | 11 ----
 .../bc/bcachefs-tools/kernel-module.nix       | 16 +-----
 pkgs/by-name/bc/bcachefs-tools/package.nix    | 56 ++++---------------
 4 files changed, 11 insertions(+), 83 deletions(-)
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
index 7da6a0a0e7d3..1d392d30396e 100644
--- a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
@@ -1,6 +1,5 @@
 bcachefs-tools:
 {
-  lib,
   stdenv,
   kernelModuleMakeFlags,
   kernel,
@@ -16,19 +15,6 @@ stdenv.mkDerivation {
 
   src = bcachefs-tools.dkms;
 
-  patches = [
-    ./compat-6.18.64.patch
-  ]
-  ++ lib.optionals (lib.versionAtLeast kernel.version "7.3.6") [
-    # needs a version gate because the new API doesn't exist in older versions
-    ./compat-7.3.6.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/fs/bcachefs/Makefile \
-      --replace-fail '$(objtree)/vmlinux' '${kernel.dev}/vmlinux'
-  '';
-
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   enableParallelBuilding = true;
@@ -67,6 +53,6 @@ stdenv.mkDerivation {
       platforms
       ;
 
-    broken = !(lib.versionAtLeast kernel.version "6.16" && lib.versionOlder kernel.version "7.4");
+    broken = kernel.kernelOlder "6.18" || kernel.kernelAtLeast "7.5";
   };
 }
diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index b27075ac7ff0..100deffb4d71 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -2,74 +2,45 @@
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
   rust-bindgen,
+  systemdMinimal,
   jq,
   makeWrapper,
   nix-update-script,
   versionCheckHook,
   nixosTests,
   installShellFiles,
-  fuseSupport ? false,
   udevCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bcachefs-tools";
-  version = "1.39.7";
+  version = "1.40.1";
 
   src = fetchFromGitHub {
     owner = "koverstreet";
     repo = "bcachefs-tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H8uzTohV30NU1wYhr/WXN76g1zDqGEzRE5QZcmcM7Jc=";
+    hash = "sha256-xjk4M10EnW6DE7dcJ6FzvSX+sNYSWzj2M4amzaVhFd0=";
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
+    hash = "sha256-H9vyGBAAn+hyNZGLepWuSqdJgeGGNA2KOoKdLsx59yM=";
   };
 
   postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail "target/release/bcachefs" "target/${stdenv.hostPlatform.rust.rustcTargetSpec}/release/bcachefs"
-
-    substituteInPlace src/commands/mount.rs \
+    substituteInPlace src/commands/mount.rs src/commands/format_util.rs \
       --replace-fail 'std::process::Command::new("modprobe")' 'std::process::Command::new("${lib.getExe' kmod "modprobe"}")'
   '';
 
@@ -86,19 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -112,8 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PKGCONFIG_GENERATORDIR=$(out)/lib/systemd/system-generators"
     "PKGCONFIG_SERVICEDIR=$(out)/lib/systemd/system"
     "PKGCONFIG_UDEVDIR=$(out)/lib/udev"
-  ]
-  ++ lib.optional fuseSupport "BCACHEFS_FUSE=1";
+  ];
 
   enableParallelBuilding = true;
 
@@ -125,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
     "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";
+    SYSTEMD_ASK_PASSWORD = lib.getExe' systemdMinimal "systemd-ask-password";
   };
 
   doInstallCheck = true;
