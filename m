From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rust: 1.100.0 -> 1.101.0
Date: Wed, 23 Dec 2026 22:49:50 +0000
Message-ID: <606683.patch.b532c045fab9@nixpkgs.nixlore.dev>
In-Reply-To: <606683@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683/commits/b532c045fab9cd28e9ada46d1dd934125c9df873
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to your regularly scheduled programming after... many bumps (pun
intended?) in the road. (<3 @whispersofthedawn for dealing with a
lot of it)

Blog: tktktk
Changelog: tktktk
Diff: tktk
---
 pkgs/development/compilers/rust/1_100.nix | 127 ----------------------
 pkgs/development/compilers/rust/1_101.nix | 115 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   8 +-
 3 files changed, 119 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/development/compilers/rust/1_100.nix
 create mode 100644 pkgs/development/compilers/rust/1_101.nix

diff --git a/pkgs/development/compilers/rust/1_100.nix b/pkgs/development/compilers/rust/1_100.nix
deleted file mode 100644
index 8f226741fda3..000000000000
--- a/pkgs/development/compilers/rust/1_100.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-# New rust versions should first go to staging.
-# Things to check after updating:
-# 1. Rustc should produce rust binaries on x86_64-linux, aarch64-linux and x86_64-darwin:
-#    i.e. nix-shell -p fd or @GrahamcOfBorg build fd on github
-#    This testing can be also done by other volunteers as part of the pull
-#    request review, in case platforms cannot be covered.
-# 2. The LLVM version used for building should match with rust upstream.
-#    Check the version number in the src/llvm-project git submodule in:
-#    https://github.com/rust-lang/rust/blob/<version-tag>/.gitmodules
-
-# Note: The way this is structured is:
-# 1. Import default.nix, and apply arguments as needed for the file-defined function
-# 2. Implicitly, all arguments to this file are applied to the function that is imported.
-#    if you want to add an argument to default.nix's top-level function, but not the function
-#    it instantiates, add it to the `removeAttrs` call below.
-{
-  stdenv,
-  lib,
-  newScope,
-  callPackage,
-  pkgsBuildTarget,
-  pkgsBuildBuild,
-  pkgsBuildHost,
-  pkgsHostTarget,
-  pkgsTargetTarget,
-  makeRustPlatform,
-  wrapRustcWith,
-  llvmPackages_23,
-  llvm,
-  cargo-auditable,
-  wrapCCWith,
-  overrideCC,
-  fetchpatch,
-}@args:
-let
-  llvmSharedFor =
-    pkgSet:
-    pkgSet.llvmPackages_23.libllvm.override (
-      {
-        enableSharedLibraries = true;
-      }
-      // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
-        # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
-        stdenv = pkgSet.stdenv.override {
-          allowedRequisites = null;
-          cc = pkgSet.pkgsBuildHost.llvmPackages_23.clangUseLLVM;
-        };
-      }
-    );
-in
-import ./default.nix
-  {
-    rustcVersion = "1.100.1";
-    rustcSha256 = "sha256-Z6blGbF3tfYss2haIAUn/A/Ghd9AozyiAX8Uuv1r9xA=";
-
-    llvmSharedForBuild = llvmSharedFor pkgsBuildBuild;
-    llvmSharedForHost = llvmSharedFor pkgsBuildHost;
-    llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
-    llvmPackages = llvmPackages_23;
-
-    inherit cargo-auditable;
-
-    # For use at runtime
-    llvmShared = llvmSharedFor pkgsHostTarget;
-
-    # Note: the version MUST be the same version that we are building. Upstream
-    # ensures that each released compiler can compile itself:
-    # https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438244363
-    bootstrapVersion = "1.100.1";
-
-    # fetch hashes by running `print-hashes.sh ${bootstrapVersion}`
-    bootstrapHashes = {
-      i686-unknown-linux-gnu = "1b27023e907f08ffb6730f2628141afd433322dd53c52f2f2fddfc5681f04e4f";
-      x86_64-unknown-linux-gnu = "0b9af2dbe8d25733adcaac2da452fbe3e43cf4300255102d20d4d1c2e386935d";
-      x86_64-unknown-linux-musl = "6eaa7d05e600627ee1e8aadb219cd5ce05340a20ad2b94ebf0b2a8f6a92e6090";
-      arm-unknown-linux-gnueabihf = "ea548e10c11b5086b65f496c8875d2b29fb6265b3ce468be5c3cd2c7f56f852a";
-      armv7-unknown-linux-gnueabihf = "52c9e9c91d055f386cff27fb86880d0954afbc8144d1ab051207dadfbd8b875c";
-      aarch64-unknown-linux-gnu = "f86f656ac30e656a306e3af48b8333fe9e9616454301714358c05a91dfd2754e";
-      aarch64-unknown-linux-musl = "7eb70befcbc1d16043f2739980fd11e7f374283f3040e151bbfdb7d8e3ce1091";
-      x86_64-apple-darwin = "ff43997697fd874b04bdf0fc07eeaeb849da8f311a09801a5e40a97080b1585b";
-      aarch64-apple-darwin = "260b1c6e421cfb932227fad97cf3a0556c8ab85517aa1ac574e7489487c238f9";
-      powerpc64-unknown-linux-gnu = "29ea8eb1cee305262972d43bd9b1b5a7220e9ae118a49fad9c07a60d9af7fa2f";
-      powerpc64le-unknown-linux-gnu = "3622e07b266351bb7116146d5939473d2cddb04dbc25c25a63798cf841df9139";
-      powerpc64le-unknown-linux-musl = "945c8585c405d2d0d1b4c75bdb8724a3fd8db00dfe1a6edfd7965d4d81f68171";
-      riscv64gc-unknown-linux-gnu = "2cd24bfa2d1c5b7f608576131c343bcffa7abce1831d8ce426076501f3df62f1";
-      s390x-unknown-linux-gnu = "0c2ac944ff8522eb14dd80cd63432d59d38b8227b8879315dd35d9882b685549";
-      loongarch64-unknown-linux-gnu = "65905768192e74d8713e3e600a6899e904a4e76b5a5065f8239480e32672fb46";
-      loongarch64-unknown-linux-musl = "7c8e0099347440275fe5ef290212be8815cfaaf706379bbd1aba0ca4e1323215";
-      x86_64-unknown-freebsd = "64b4de8f44117ec23a15bb1760d4e50d6cb26dbe4d99d61d3315a268e8da8718";
-    };
-
-    selectRustPackage = pkgs: pkgs.rust_1_100;
-
-    rustcPatches = [
-      # remove when upgrading to 1.101.0
-      # https://github.com/rust-lang/rust/pull/163289
-      (fetchpatch {
-        name = "rustc-pass-chosen-stack-size-to-llvm-worker-threads.patch";
-        url = "https://github.com/rust-lang/rust/commit/0f125fae31e2edec291b23707f0ee9eed9753202.patch";
-        hash = "sha256-VlYIo3MolTg7AkBSqT3GkuiCufwFcVrekRuit91yXyE=";
-      })
-
-      # remove when upgrading to 1.101.0
-      # https://github.com/rust-lang/rust/pull/163483
-      # cargo 1.100 has several stricter lints, which upstream only fixed when
-      # upgrading their bootstrap compiler to 1.100 during the 1.101 cycle.
-      # thus, building rust 1.100 with rust 1.100 fails since warnings are
-      # fatal by default.
-      (fetchpatch {
-        name = "rust-adjust-for-cargo-1.100-lints.patch";
-        url = "https://github.com/rust-lang/rust/commit/daa24324904fa6aa460a22de733068c8dcb0323d.patch";
-        hash = "sha256-q+5vLk7AB3w0acznCtEOCEnNiMDn/uGmARmpm4UrOn8=";
-      })
-    ];
-  }
-
-  (
-    removeAttrs args [
-      "llvmPackages_23"
-      "llvm"
-      "wrapCCWith"
-      "overrideCC"
-      "pkgsHostTarget"
-      "fetchpatch"
-      "cargo-auditable"
-    ]
-  )
diff --git a/pkgs/development/compilers/rust/1_101.nix b/pkgs/development/compilers/rust/1_101.nix
new file mode 100644
index 000000000000..0ffd9ff4d63b
--- /dev/null
+++ b/pkgs/development/compilers/rust/1_101.nix
@@ -0,0 +1,115 @@
+# New rust versions should first go to staging.
+# Things to check after updating:
+# 1. Rustc should produce rust binaries on x86_64-linux, aarch64-linux and x86_64-darwin:
+#    i.e. nix-shell -p fd or @GrahamcOfBorg build fd on github
+#    This testing can be also done by other volunteers as part of the pull
+#    request review, in case platforms cannot be covered.
+# 2. The LLVM version used for building should match with rust upstream.
+#    Check the version number in the src/llvm-project git submodule in:
+#    https://github.com/rust-lang/rust/blob/<version-tag>/.gitmodules
+
+# Note: The way this is structured is:
+# 1. Import default.nix, and apply arguments as needed for the file-defined function
+# 2. Implicitly, all arguments to this file are applied to the function that is imported.
+#    if you want to add an argument to default.nix's top-level function, but not the function
+#    it instantiates, add it to the `removeAttrs` call below.
+{
+  stdenv,
+  lib,
+  newScope,
+  callPackage,
+  pkgsBuildTarget,
+  pkgsBuildBuild,
+  pkgsBuildHost,
+  pkgsHostTarget,
+  pkgsTargetTarget,
+  makeRustPlatform,
+  wrapRustcWith,
+  llvmPackages_23,
+  llvm,
+  cargo-auditable,
+  wrapCCWith,
+  overrideCC,
+  fetchpatch,
+}@args:
+let
+  llvmSharedFor =
+    pkgSet:
+    pkgSet.llvmPackages_23.libllvm.override (
+      {
+        enableSharedLibraries = true;
+      }
+      // lib.optionalAttrs (stdenv.targetPlatform.useLLVM or false) {
+        # Force LLVM to compile using clang + LLVM libs when targeting pkgsLLVM
+        stdenv = pkgSet.stdenv.override {
+          allowedRequisites = null;
+          cc = pkgSet.pkgsBuildHost.llvmPackages_23.clangUseLLVM;
+        };
+      }
+    );
+in
+import ./default.nix
+  {
+    rustcVersion = "1.101.0";
+    rustcSha256 = "sha256-g9pKW/4vTnmC4Dz3uoAwBqbn0oihx7bYqY68sutaDt8=";
+
+    llvmSharedForBuild = llvmSharedFor pkgsBuildBuild;
+    llvmSharedForHost = llvmSharedFor pkgsBuildHost;
+    llvmSharedForTarget = llvmSharedFor pkgsBuildTarget;
+    llvmPackages = llvmPackages_23;
+
+    inherit cargo-auditable;
+
+    # For use at runtime
+    llvmShared = llvmSharedFor pkgsHostTarget;
+
+    # Note: the version MUST be the same version that we are building. Upstream
+    # ensures that each released compiler can compile itself:
+    # https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2438244363
+    bootstrapVersion = "1.101.0";
+
+    # fetch hashes by running `print-hashes.sh ${bootstrapVersion}`
+    bootstrapHashes = {
+      i686-unknown-linux-gnu = "7dcf69753647872a5f50cf081f95d6b7c4881824bab8a35d4cf78f892977406b";
+      x86_64-unknown-linux-gnu = "1b475e3379079ae73240afe6dac0bef2c2319a8d999cd5a8f7eea708b59168fd";
+      x86_64-unknown-linux-musl = "f3889f6e1df55553e80811b6fafbc46f0d6ef60be637aca0ba787b63199353d4";
+      arm-unknown-linux-gnueabihf = "abd804cb80fa6a0f60e21c92ab13dce29cfb75259e85734ceddbe4627ec45a7d";
+      armv7-unknown-linux-gnueabihf = "17a8890beaf1168b48b8c64d6957d93723cfe7ed434a6f80649bc8842efa0be4";
+      aarch64-unknown-linux-gnu = "d0f91aacd377d8f16d4b8eb6bb22e82bba763ac55764bcce113c94c10704e4f7";
+      aarch64-unknown-linux-musl = "22533e9584814eb24338a04460ed158b228492e0c805e6b2a5103ca444341353";
+      x86_64-apple-darwin = "3da994617efc98c3c440257e1791ef0cce94c7eac314d5e6bdadcaa8baa1be49";
+      aarch64-apple-darwin = "14542a187258f8635fb61a0b37efed2df5b02026fe1fa09f35be7e2187c694b4";
+      powerpc64-unknown-linux-gnu = "59e7f537be1d76fd6e159969490dcef8b8f4c3e290d11ed9438b23c2375e8679";
+      powerpc64le-unknown-linux-gnu = "2e3436acb6933d9c0118f4a481da21f5dc16d36c9f470e9ea589ee8497357247";
+      powerpc64le-unknown-linux-musl = "3d9e944b00aa51061c7b57c39b08c23fc1dd993e1c5371e4a3d0ed8706a8cbe9";
+      riscv64gc-unknown-linux-gnu = "9099d93e2fb6d7f75e5291da1fce517642a3758f4031006e680d0f99566843e7";
+      s390x-unknown-linux-gnu = "0afa10c091a5435b088313ae4c228862d46971121a4e6c9b3018c011871144ad";
+      loongarch64-unknown-linux-gnu = "74b77efbf6a48fa0f27eabb1dca6d8bebe20b019bd8ac7bc6863cbec69cd6c92";
+      loongarch64-unknown-linux-musl = "198a336b7ddf7c3d5fbc56be350886f926e18bc0e4212785f74658f7eecb3045";
+      x86_64-unknown-freebsd = "9bae5c0ca18e5d5c8e830e17baa646d0d3fefd6a4773a53096d526a29ee5a50d";
+    };
+
+    selectRustPackage = pkgs: pkgs.rust_1_101;
+
+    rustcPatches = [
+      # remove when upgrading to 1.102.0
+      # https://github.com/rust-lang/rust/pull/168136
+      (fetchpatch {
+        name = "rustc-fix-documenting-atomic-for-non-atomic-targets.patch";
+        url = "https://github.com/rust-lang/rust/commit/4f3a83440c09610ac54363df3db2f67fe93eeb84.patch";
+        hash = "sha256-LeFiiucA8QHUpNrB8rpFJlnKGmlFO/ARZ0LCce/zIR0=";
+      })
+    ];
+  }
+
+  (
+    removeAttrs args [
+      "llvmPackages_23"
+      "llvm"
+      "wrapCCWith"
+      "overrideCC"
+      "pkgsHostTarget"
+      "fetchpatch"
+      "cargo-auditable"
+    ]
+  )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fac40eb76e03..78d2f4b86372 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3618,14 +3618,14 @@ with pkgs;
   wrapRustcWith = { rustc-unwrapped, ... }@args: callPackage ../build-support/rust/rustc-wrapper args;
   wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
 
-  rust_1_100 = callPackage ../development/compilers/rust/1_100.nix { };
-  rust = rust_1_100;
+  rust_1_101 = callPackage ../development/compilers/rust/1_101.nix { };
+  rust = rust_1_101;
 
   mrustc = callPackage ../development/compilers/mrustc { };
   mrustc-bootstrap = callPackage ../development/compilers/mrustc/bootstrap.nix { };
 
-  rustPackages_1_100 = rust_1_100.packages.stable;
-  rustPackages = rustPackages_1_100;
+  rustPackages_1_101 = rust_1_101.packages.stable;
+  rustPackages = rustPackages_1_101;
 
   inherit (rustPackages)
     cargo
