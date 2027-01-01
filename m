From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: fix build with libc++ 23
Date: Fri, 01 Jan 2027 10:52:52 +0000
Message-ID: <610105.patch.15902a934bd9@nixpkgs.nixlore.dev>
In-Reply-To: <610105@nixpkgs.nixlore.dev>
References: <610105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610105/commits/15902a934bd9517f84dd9d14e5d34dfd2f67ddc6
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude-Code:GPT-6.3
Assisted-by: Claude-Code:GLM-5.4
---
 pkgs/by-name/en/envoy/module-overrides.bazel | 6 ++++++
 pkgs/by-name/en/envoy/package.nix            | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/en/envoy/module-overrides.bazel b/pkgs/by-name/en/envoy/module-overrides.bazel
index 655e0a7cbc0a..54c5d377f073 100644
--- a/pkgs/by-name/en/envoy/module-overrides.bazel
+++ b/pkgs/by-name/en/envoy/module-overrides.bazel
@@ -5,6 +5,12 @@ single_version_override(
     patches = ["//bazel/nix:cel_cpp_antlr.patch"],
 )
 
+single_version_override(
+    module_name = "dd-trace-cpp",
+    patch_strip = 1,
+    patches = ["//bazel/nix:dd_trace_cpp_iterator.patch"],
+)
+
 single_version_override(
     module_name = "protoc-gen-validate",
     patch_strip = 1,
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 2d08ccb01c45..e8846830b6bd 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -7,6 +7,7 @@
   cmake,
   envoy,
   fetchFromGitHub,
+  fetchpatch,
   fetchurl,
   git,
   gnumake,
@@ -53,6 +54,12 @@ let
   # Include jinja2 for V8's source build (wasmRuntime = "v8"), avoiding @v8_python_deps pip fetches.
   python3Env = python3.withPackages (ps: [ ps.jinja2 ]);
 
+  # Include <iterator> for std::back_inserter with libc++ 23.
+  ddTraceCppIteratorPatch = fetchpatch {
+    url = "https://github.com/DataDog/dd-trace-cpp/commit/b225425c14aef023f1a6597366069381666a7378.patch";
+    hash = "sha256-t5S56MKmVn+mUUPNaDh5vwNonnS+pY8PCyAmGeRSxX8=";
+  };
+
   cargoBazel = rustPlatform.buildRustPackage (finalAttrs: {
     pname = "cargo-bazel";
     version = "0.74.0";
@@ -352,6 +359,7 @@ stdenv'.mkDerivation (finalAttrs: {
     substitute ${./rules_java_shebang.patch} bazel/nix/rules_java_shebang.patch \
       --subst-var-by bash "${stdenv'.shell}"
     cp ${./cel_cpp_antlr.patch} bazel/nix/cel_cpp_antlr.patch
+    cp ${ddTraceCppIteratorPatch} bazel/nix/dd_trace_cpp_iterator.patch
     cp ${./rules_buf_no_download.patch} bazel/nix/rules_buf_no_download.patch
     substitute ${./rules_rust_skip_repin.patch} bazel/nix/rules_rust_skip_repin.patch \
       --subst-var-by cargo "${cargo}/bin/cargo" \
