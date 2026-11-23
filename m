From: "glop102" <alexlikeschess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.cargoSetupHook: fix pkg-config for build dependencies
Date: Mon, 23 Nov 2026 22:21:25 +0000
Message-ID: <592304.patch.f651db53c884@nixpkgs.nixlore.dev>
In-Reply-To: <592304@nixpkgs.nixlore.dev>
References: <592304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592304/commits/f651db53c8847033d0436565fc482f627d2f9c1f
X-GitHub-Login: glop102
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assign the build dependencies from pkg-config to another
env variable for pkg-config-rs to pick up.

pkg-config provides PKG_CONFIG_FOR_BUILD
pkg-config-rs looks at HOST_PKG_CONFIG

This is to let cross-compilation that has an intermediary
step of running a tool built for the host link aginst
the correct libraries to run on the build host.

Assisted-by: OpenCode (GPT-6.2 Sol)
---
 doc/languages-frameworks/rust.section.md      | 20 ++++++++++++
 .../rust/hooks/cargo-setup-hook.sh            | 10 ++++++
 pkgs/build-support/rust/hooks/default.nix     |  3 ++
 .../build-support/rust/hooks/test/default.nix | 31 +++++++++++++++++++
 4 files changed, 64 insertions(+)

diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index 8f74466615ec..682d0b903488 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -302,6 +302,26 @@ where they are known to differ. But there are ways to customize the argument:
    --target /nix/store/...-rust/mips64el_mips3-unknown-linux-gnuabi64.json
    ```
 
+If a crate uses `pkg-config` to find a native library for both a build
+dependency (such as a procedural macro) and the final program, declare both
+versions of the library. For example:
+
+```nix
+rustPlatform.buildRustPackage {
+  # ...
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    sqlite
+  ];
+  buildInputs = [ sqlite ];
+}
+```
+
+`cargoSetupHook` makes the `depsBuildBuild` wrapper available as
+`HOST_PKG_CONFIG`, which is the name the Rust `pkg-config` crate uses for
+build-platform probes. Probes for the final program keep using `PKG_CONFIG`.
+
 ### Running package tests {#running-package-tests}
 
 When using `buildRustPackage`, the `checkPhase` is enabled by default and runs
diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 6cafeef0e3d1..0cc0e38066a7 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -158,6 +158,16 @@ cargoSetupBuildJobs() {
 
 postUnpackHooks+=(cargoSetupBuildJobs)
 
+# pkg-config-rs calls Cargo's build platform HOST. Without this mapping,
+# build dependencies and proc macros can probe libraries for the Nix host.
+cargoSetupPkgConfig() {
+  if [[ -n "${PKG_CONFIG_FOR_BUILD-}" && ! -v HOST_PKG_CONFIG ]]; then
+    export HOST_PKG_CONFIG="$PKG_CONFIG_FOR_BUILD"
+  fi
+}
+
+preConfigureHooks+=(cargoSetupPkgConfig)
+
 if [[ -z "${dontCargoUseSystemLibs-}" ]]; then
   preConfigureHooks+=(cargoUseSystemLibs)
 fi
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 45dda1fd0dce..b5442398c5fd 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -107,8 +107,11 @@
 
     passthru.tests = {
       test = tests.rust-hooks.cargoSetupHook;
+      pkgConfig = tests.rust-hooks.cargoSetupHookPkgConfig;
       ${if stdenv.hostPlatform.isLinux then "testCross" else null} =
         pkgsCross.riscv64.tests.rust-hooks.cargoSetupHook;
+      ${if stdenv.hostPlatform.isLinux then "pkgConfigCross" else null} =
+        pkgsCross.aarch64-multiplatform.tests.rust-hooks.cargoSetupHookPkgConfig;
     };
     meta.license = lib.licenses.mit;
   } ./cargo-setup-hook.sh;
diff --git a/pkgs/build-support/rust/hooks/test/default.nix b/pkgs/build-support/rust/hooks/test/default.nix
index 505c3edd577a..24bcdf74728e 100644
--- a/pkgs/build-support/rust/hooks/test/default.nix
+++ b/pkgs/build-support/rust/hooks/test/default.nix
@@ -2,6 +2,10 @@
   rustPlatform,
   stdenv,
   cargo,
+  lib,
+  pkg-config,
+  buildPackages,
+  zlib,
 }:
 {
   /*
@@ -26,6 +30,33 @@
     '';
   };
 
+  cargoSetupHookPkgConfig = stdenv.mkDerivation {
+    name = "test-cargoSetupHook-pkg-config";
+    strictDeps = true;
+    dontCargoSetupPostUnpack = true;
+    dontCargoUseSystemLibs = true;
+    cargoVendorDir = ".";
+    depsBuildBuild = [ pkg-config ];
+    nativeBuildInputs = [
+      rustPlatform.cargoSetupHook
+      pkg-config
+      zlib
+    ];
+    buildInputs = [ zlib ];
+
+    phases = [
+      "configurePhase"
+      "installPhase"
+    ];
+    postConfigure = ''
+      test "$("$HOST_PKG_CONFIG" --variable=includedir zlib)" = "${lib.getDev buildPackages.zlib}/include"
+      test "$("$PKG_CONFIG" --variable=includedir zlib)" = "${lib.getDev zlib}/include"
+    '';
+    installPhase = ''
+      touch "$out"
+    '';
+  };
+
   cargoBuildHook = stdenv.mkDerivation {
     name = "test-cargoBuildHook";
     src = ./example-rust-project;
