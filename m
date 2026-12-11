From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] deno: 2.9.8 -> 2.9.9; rusty-v8: 150.4.0 -> 158.0.0
Date: Fri, 11 Dec 2026 13:19:09 +0000
Message-ID: <600794.patch.e983ecece0e4@nixpkgs.nixlore.dev>
In-Reply-To: <600794@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794/commits/e983ecece0e4460914b19c2f9c3f6ec181edfba4
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes modifications to our patch files and the rusty-v8 build
scripts, as we use rustc 1.99, while upstream already depends on 1.100.
Also, upstream enabled the usage of metagen, which we have to accomodate
by adding glibc to its search path.

Assisted-by: opencode + claude opus 5.5
---
 pkgs/by-name/de/deno/package.nix              |  6 +-
 pkgs/by-name/de/deno/rusty-v8/default.nix     | 19 ++++--
 .../rusty-v8/librusty_v8_no_downloads.patch   |  7 ++-
 pkgs/by-name/de/deno/rusty-v8/llvm22.patch    | 58 ++++++++-----------
 4 files changed, 47 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 0a45d374e1d4..6de2618dc8bd 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -39,7 +39,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "deno";
-  version = "2.9.8";
+  version = "2.9.9";
 
   __structuredAttrs = true;
 
@@ -54,10 +54,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "deno";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true; # required for tests
-    hash = "sha256-piJetMgFpg8xzEveqRQEq4kJINaLRDOrHp7Nd0z8wok=";
+    hash = "sha256-UkyuV980fiPSVXAGs9O5LMCSo/WH0rl7PHvWnauP/Kk";
   };
 
-  cargoHash = "sha256-LNYXzS0oespQMeT/1fGcOvaDy5ErVeY7jUPL19OgeZ4=";
+  cargoHash = "sha256-I7uEIFbCfuOKDkQZEVs894SRVIwRcdjJRG/UFaaQVOk=";
 
   patches = [
     ./patches/0002-tests-replace-hardcoded-paths.patch
diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index 5459ec2b1a24..043cdcf5f791 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -71,14 +71,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rusty-v8";
-  version = "150.4.0";
+  version = "158.0.0";
 
   src = fetchFromGitHub {
     owner = "denoland";
     repo = "rusty_v8";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-dzFIzoMgs5UmUcCnl2XiGBBjPnPuVhvT6JS56y+xvoo=";
+    hash = "sha256-h+/FA+z/V83CGcBL0HQnEoIkuCYlrgfhjIyS4rIVMio=";
   };
 
   patches = [
@@ -92,7 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./librusty_v8-darwin-fix-__rust_no_alloc_shim_is_unstable_v2.patch
   ];
 
-  cargoHash = "sha256-OSHGZLGO1UKf8HQVV9iH+XanCOJoc301UvoI8jXoygw=";
+  cargoHash = "sha256-iADkX/Ot9LmMstOeLy+I20MnFw+QGIq9PydHSmiqWmE=";
 
   nativeBuildInputs = [
     llvmPackages.clang
@@ -133,11 +133,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "rustc_version=\"${rustc.version}\""
         "rust_sysroot_absolute=\"${rustToolchain}\""
         "rust_bindgen_root=\"${rustToolchain}\""
+        "v8_metagen_libclang_so=\"${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}\""
+        "v8_metagen_libclang_bindings_dir=\"${llvmPackages.libclang.src}/clang/bindings/python\""
+        "added_rust_stdlib_libs=[\"addr2line\",\"adler2\",\"gimli\",\"miniz_oxide\"]" # required for rustc backtrace support
+      ]
+      ++ lib.optionals stdenv.targetPlatform.isDarwin [
+        "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
+        "enable_lld_read_workers=false" # only available since lld 22, we still use 21
       ]
-      ++ lib.optional stdenv.targetPlatform.isDarwin "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
     );
     LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
     CLANG_BASE_PATH = clangBasePath;
+  }
+  // lib.optionalAttrs stdenv.targetPlatform.isLinux {
+    # metagen parses with libclang directly, bypassing the cc-wrapper that adds the libc headers.
+    # This re-adds the required headers.
+    CPLUS_INCLUDE_PATH = "${lib.getDev glibc}/include";
   };
 
   buildFeatures = [ "simdutf" ];
diff --git a/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
index 90baaf8ac2fc..4dfaa3e8e2ff 100644
--- a/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
+++ b/pkgs/by-name/de/deno/rusty-v8/librusty_v8_no_downloads.patch
@@ -1,16 +1,17 @@
 diff --git a/build.rs b/build.rs
-index 970e88bb..afb92e8a 100644
+index d777ae27..b2cace39 100644
 --- a/build.rs
 +++ b/build.rs
-@@ -251,7 +251,6 @@ fn build_v8(is_asan: bool) {
+@@ -393,8 +393,6 @@ fn build_v8(is_asan: bool) {
      download_ninja_gn_binaries();
    }
  
 -  download_rust_toolchain();
+-  download_gcs_dep("third_party/llvm-libclang");
  
    // `#[cfg(...)]` attributes don't work as expected from build.rs -- they refer to the configuration
    // of the host system which the build.rs script will be running on. In short, `cfg!(target_<os/arch>)`
-@@ -461,17 +460,6 @@ fn maybe_clone_repo(dest: &str, repo: &str) {
+@@ -727,17 +725,6 @@ fn maybe_clone_repo(dest: &str, repo: &str) {
  }
  
  fn maybe_install_sysroot(arch: &str) {
diff --git a/pkgs/by-name/de/deno/rusty-v8/llvm22.patch b/pkgs/by-name/de/deno/rusty-v8/llvm22.patch
index aafc7e322e63..a8328b1c311e 100644
--- a/pkgs/by-name/de/deno/rusty-v8/llvm22.patch
+++ b/pkgs/by-name/de/deno/rusty-v8/llvm22.patch
@@ -1,9 +1,31 @@
 Submodule build contains modified content
 diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 1b53cb1d4..724f867f5 100644
+index 5f3151cd9..2e95eec23 100644
 --- a/build/config/compiler/BUILD.gn
 +++ b/build/config/compiler/BUILD.gn
-@@ -1916,7 +1916,6 @@ ubsan_hardening("c_array_bounds") {
+@@ -608,7 +608,6 @@ config("compiler") {
+     cflags += [ "-fcolor-diagnostics" ]
+     if (!is_wasm) {
+       if (!is_win) {
+-        cflags += [ "-fdiagnostics-show-inlining-chain" ]
+       } else {
+         # Combine after https://github.com/llvm/llvm-project/pull/192241
+         cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
+@@ -644,13 +643,6 @@ config("compiler") {
+       ]
+     }
+ 
+-    # The performance improvement does not seem worth the risk. See
+-    # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
+-    # for discussion.
+-    if (!is_wasm) {
+-      cflags += [ "-fno-lifetime-dse" ]
+-    }
+-
+     # TODO(hans): Remove this once Clang generates better optimized debug info
+     # by default. https://crbug.com/765793
+     cflags += [
+@@ -1649,7 +1641,6 @@ ubsan_hardening("c_array_bounds") {
    # the related warning about "unsafe-buffer-usage-in-static-sized-array",
    # since we know that the array bounds sanitizing will catch any out-of-
    # bounds accesses.
@@ -11,23 +33,11 @@ index 1b53cb1d4..724f867f5 100644
  }
  
  # Enable UBSan subset to ensure we always hit `return` statement in non-void
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index 1b53cb1d4..51367ceb2 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -601,7 +601,6 @@ config("compiler") {
-     # Flags for diagnostics.
-     cflags += [ "-fcolor-diagnostics" ]
-     if (!is_win) {
--      cflags += [ "-fdiagnostics-show-inlining-chain" ]
-     } else {
-       # Combine after https://github.com/llvm/llvm-project/pull/192241
-       cflags += [ "/clang:-fdiagnostics-show-inlining-chain" ]
 diff --git a/build/config/sanitizers/sanitizers.gni b/build/config/sanitizers/sanitizers.gni
 index 329a2fc8b..083b635e3 100644
 --- a/build/config/sanitizers/sanitizers.gni
 +++ b/build/config/sanitizers/sanitizers.gni
-@@ -535,12 +535,6 @@ template("ubsan_hardening") {
+@@ -536,12 +536,6 @@ template("ubsan_hardening") {
          "-fsanitize=${invoker.sanitizer}",
          "-fsanitize-trap=${invoker.sanitizer}",
  
@@ -40,21 +50,3 @@ index 329a2fc8b..083b635e3 100644
        ]
        if (defined(invoker.cflags)) {
          cflags += invoker.cflags
-diff --git a/build/config/compiler/BUILD.gn b/build/config/compiler/BUILD.gn
-index ff8022f04..59699e1d4 100644
---- a/build/config/compiler/BUILD.gn
-+++ b/build/config/compiler/BUILD.gn
-@@ -625,13 +625,6 @@ config("compiler") {
-       ]
-     }
- 
--    # The performance improvement does not seem worth the risk. See
--    # https://crbug.com/484082200 for background and https://crrev.com/c/7593035
--    # for discussion.
--    if (!is_wasm) {
--      cflags += [ "-fno-lifetime-dse" ]
--    }
--
-     # TODO(hans): Remove this once Clang generates better optimized debug info
-     # by default. https://crbug.com/765793
-     cflags += [
