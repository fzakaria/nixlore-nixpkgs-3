From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.mistralai-vibe-harness: init at 0.1.49
Date: Tue, 15 Dec 2026 02:21:07 +0000
Message-ID: <602610.patch.61e2940bcf8b@nixpkgs.nixlore.dev>
In-Reply-To: <602610@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610/commits/61e2940bcf8be7d3e7618f2b13790c70c82363ce
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/mistral-vibe/librusty_v8.nix  | 45 -----------
 pkgs/by-name/mi/mistral-vibe/package.nix      |  2 +-
 .../mistralai-vibe-harness/default.nix        | 78 +++++++++++++++++++
 .../mistralai-vibe-harness/librusty_v8.nix    | 46 +++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 127 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/by-name/mi/mistral-vibe/librusty_v8.nix
 create mode 100644 pkgs/development/python-modules/mistralai-vibe-harness/default.nix
 create mode 100644 pkgs/development/python-modules/mistralai-vibe-harness/librusty_v8.nix

diff --git a/pkgs/by-name/mi/mistral-vibe/librusty_v8.nix b/pkgs/by-name/mi/mistral-vibe/librusty_v8.nix
deleted file mode 100644
index 2c8a016728a3..000000000000
--- a/pkgs/by-name/mi/mistral-vibe/librusty_v8.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-let
-  # Must match the `v8` crate version in harness/core/Cargo.lock
-  version = "150.3.0";
-
-  fetch =
-    { file, hashes }:
-    fetchurl {
-      name = "${file}-${version}";
-      # deno_core enables the `simdutf` feature of the v8 crate
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${version}/${file}_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}${
-        if file == "librusty_v8" then ".a.gz" else ".rs"
-      }";
-      hash =
-        hashes.${stdenv.hostPlatform.system}
-          or (throw "librusty_v8 is not available for ${stdenv.hostPlatform.system}");
-      meta = {
-        inherit version;
-        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      };
-    };
-in
-{
-  archive = fetch {
-    file = "librusty_v8";
-    hashes = {
-      x86_64-linux = "sha256-2wl+bvpVp14L3oayuhl5g9CpG76DAfRVDEkNecB9evA=";
-      aarch64-linux = "sha256-WR80+czoM+IAeYduyM4gsR0Y6jGk9BL0u6EQGB3ZdrY=";
-      aarch64-darwin = "sha256-UfWFt8OGkwYSn/1haKjwuJqNSjhw3LBwlgwrT9fQSCU=";
-    };
-  };
-
-  srcBinding = fetch {
-    file = "src_binding";
-    hashes = {
-      x86_64-linux = "sha256-dyeCauR5vbZF6Acjn7EtH44uI956bPFvXuWSaQ0dhQY=";
-      aarch64-linux = "sha256-dyeCauR5vbZF6Acjn7EtH44uI956bPFvXuWSaQ0dhQY=";
-      aarch64-darwin = "sha256-ylrfDPicmnCtRgrnNkiy/om3SqETs8t/dXtqArdYOU8=";
-    };
-  };
-}
diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 099ff92bdfdc..2070ef562df1 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -276,7 +276,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   __darwinAllowLocalNetworking = true;
 
   passthru = {
-    librusty_v8 = callPackage ./librusty_v8.nix { };
+    inherit (python3Packages.mistralai-vibe-harness) librusty_v8;
     vibe-rs = callPackage ./vibe-rs.nix {
       inherit (finalAttrs) version src meta;
     };
diff --git a/pkgs/development/python-modules/mistralai-vibe-harness/default.nix b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
new file mode 100644
index 000000000000..4c29e95556c4
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai-vibe-harness/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  callPackage,
+  rustPlatform,
+
+  # dependencies
+  httpx,
+  jsonpatch,
+  mcp,
+  mistralai,
+  pydantic,
+  pyyaml,
+  structlog,
+  tenacity,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mistralai-vibe-harness";
+  version = "0.1.49";
+  pyproject = true;
+
+  # The source lives in a private monorepo, only the sdist is published
+  src = fetchPypi {
+    pname = "mistralai_vibe_harness";
+    inherit (finalAttrs) version;
+    hash = "sha256-KyEOjp0iOdSNENaJbXGCLtZO63QZ73kUHFBZNEoIkk0=";
+  };
+
+  cargoRoot = "harness/core";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "mistralai_vibe_harness-${finalAttrs.version}/${finalAttrs.cargoRoot}";
+    hash = "sha256-4IjDxmUgBApVgNxYFnYmlKGPWcBqYkn60rkzIH+NWi0=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  env = {
+    # The v8 crate would otherwise download these at build time
+    RUSTY_V8_ARCHIVE = finalAttrs.passthru.librusty_v8.archive;
+    RUSTY_V8_SRC_BINDING_PATH = finalAttrs.passthru.librusty_v8.srcBinding;
+  };
+
+  dependencies = [
+    httpx
+    jsonpatch
+    mcp
+    mistralai
+    pydantic
+    pyyaml
+    structlog
+    tenacity
+  ];
+
+  pythonImportsCheck = [
+    "mistralai.vibe.harness"
+    "mistralai.vibe.harness.core._native"
+  ];
+
+  # The sdist does not ship any test
+  doCheck = false;
+
+  passthru = {
+    librusty_v8 = callPackage ./librusty_v8.nix { };
+  };
+
+  meta = {
+    description = "Mistral Vibe Harness runtime and bindings";
+    homepage = "https://pypi.org/project/mistralai-vibe-harness/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/development/python-modules/mistralai-vibe-harness/librusty_v8.nix b/pkgs/development/python-modules/mistralai-vibe-harness/librusty_v8.nix
new file mode 100644
index 000000000000..a11d31ebf393
--- /dev/null
+++ b/pkgs/development/python-modules/mistralai-vibe-harness/librusty_v8.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+let
+  # Must match the `v8` crate version in harness/core/Cargo.lock
+  # (both in this package and in mistral-vibe, which reuses it)
+  version = "150.3.0";
+
+  fetch =
+    { file, hashes }:
+    fetchurl {
+      name = "${file}-${version}";
+      # deno_core enables the `simdutf` feature of the v8 crate
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${version}/${file}_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}${
+        if file == "librusty_v8" then ".a.gz" else ".rs"
+      }";
+      hash =
+        hashes.${stdenv.hostPlatform.system}
+          or (throw "librusty_v8 is not available for ${stdenv.hostPlatform.system}");
+      meta = {
+        inherit version;
+        sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+      };
+    };
+in
+{
+  archive = fetch {
+    file = "librusty_v8";
+    hashes = {
+      x86_64-linux = "sha256-2wl+bvpVp14L3oayuhl5g9CpG76DAfRVDEkNecB9evA=";
+      aarch64-linux = "sha256-WR80+czoM+IAeYduyM4gsR0Y6jGk9BL0u6EQGB3ZdrY=";
+      aarch64-darwin = "sha256-UfWFt8OGkwYSn/1haKjwuJqNSjhw3LBwlgwrT9fQSCU=";
+    };
+  };
+
+  srcBinding = fetch {
+    file = "src_binding";
+    hashes = {
+      x86_64-linux = "sha256-dyeCauR5vbZF6Acjn7EtH44uI956bPFvXuWSaQ0dhQY=";
+      aarch64-linux = "sha256-dyeCauR5vbZF6Acjn7EtH44uI956bPFvXuWSaQ0dhQY=";
+      aarch64-darwin = "sha256-ylrfDPicmnCtRgrnNkiy/om3SqETs8t/dXtqArdYOU8=";
+    };
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 02eb2203c948..3a897909f883 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11202,6 +11202,8 @@ self: super: with self; {
 
   mistralai = callPackage ../development/python-modules/mistralai { };
 
+  mistralai-vibe-harness = callPackage ../development/python-modules/mistralai-vibe-harness { };
+
   mistune = callPackage ../development/python-modules/mistune { };
 
   mistune_2 = callPackage ../development/python-modules/mistune/2.nix { };
