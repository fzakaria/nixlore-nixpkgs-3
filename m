From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] deno: use attrset for GN args
Date: Fri, 11 Dec 2026 13:19:11 +0000
Message-ID: <600794.patch.fed7d8f4ade3@nixpkgs.nixlore.dev>
In-Reply-To: <600794@nixpkgs.nixlore.dev>
References: <600794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600794/commits/fed7d8f4ade346fb899de7f5c088e1477f3ed388
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a proper attrset to GN args string function.

Assisted-by: opencode + claude opus 5.6
---
 pkgs/by-name/de/deno/rusty-v8/default.nix | 50 +++++++++++++++--------
 1 file changed, 34 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/de/deno/rusty-v8/default.nix b/pkgs/by-name/de/deno/rusty-v8/default.nix
index 043cdcf5f791..60f7074c1297 100644
--- a/pkgs/by-name/de/deno/rusty-v8/default.nix
+++ b/pkgs/by-name/de/deno/rusty-v8/default.nix
@@ -22,6 +22,19 @@
   deno,
 }:
 let
+  toGn =
+    v:
+    if lib.isBool v then
+      lib.boolToString v
+    else if lib.isString v then
+      ''"${lib.escape [ "\\" "\"" "$" ] v}"''
+    else if lib.isList v then
+      "[${lib.concatMapStringsSep "," toGn v}]"
+    else
+      toGn (toString v);
+
+  mkGnFlags = lib.concatMapAttrsStringSep " " (k: v: "${k}=${toGn v}");
+
   rustToolchain = symlinkJoin {
     name = "rusty-v8-rust-toolchain";
     paths = [
@@ -125,22 +138,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
     NINJA = lib.getExe ninja;
     GN = lib.getExe gn;
     RUSTC_BOOTSTRAP = 1;
-    EXTRA_GN_ARGS = lib.concatStringsSep " " (
-      [
-        "use_system_libffi=true"
-        "use_sysroot=false" # prevent download of debian sysroot
-        "clang_version=\"${lib.versions.major llvmPackages.clang.version}\""
-        "rustc_version=\"${rustc.version}\""
-        "rust_sysroot_absolute=\"${rustToolchain}\""
-        "rust_bindgen_root=\"${rustToolchain}\""
-        "v8_metagen_libclang_so=\"${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}\""
-        "v8_metagen_libclang_bindings_dir=\"${llvmPackages.libclang.src}/clang/bindings/python\""
-        "added_rust_stdlib_libs=[\"addr2line\",\"adler2\",\"gimli\",\"miniz_oxide\"]" # required for rustc backtrace support
-      ]
-      ++ lib.optionals stdenv.targetPlatform.isDarwin [
-        "mac_deployment_target=\"${stdenv.targetPlatform.darwinMinVersion}\""
-        "enable_lld_read_workers=false" # only available since lld 22, we still use 21
-      ]
+    EXTRA_GN_ARGS = mkGnFlags (
+      {
+        use_system_libffi = true;
+        use_sysroot = false; # prevent download of debian sysroot
+        rustc_version = rustc.version;
+        rust_sysroot_absolute = rustToolchain;
+        rust_bindgen_root = rustToolchain;
+        added_rust_stdlib_libs = [
+          "addr2line"
+          "adler2"
+          "gimli"
+          "miniz_oxide"
+        ]; # required for rustc backtrace support
+        clang_version = lib.versions.major llvmPackages.clang.version;
+        v8_metagen_libclang_so = "${lib.getLib llvmPackages.libclang}/lib/libclang${stdenv.hostPlatform.extensions.sharedLibrary}";
+        v8_metagen_libclang_bindings_dir = "${llvmPackages.libclang.src}/clang/bindings/python";
+      }
+      // lib.optionalAttrs stdenv.targetPlatform.isDarwin {
+        mac_deployment_target = stdenv.targetPlatform.darwinMinVersion;
+        enable_lld_read_workers = false; # only available since lld 22, we still use 21
+      }
     );
     LIBCLANG_PATH = lib.makeLibraryPath [ llvmPackages.libclang ];
     CLANG_BASE_PATH = clangBasePath;
