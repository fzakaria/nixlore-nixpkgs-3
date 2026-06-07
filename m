From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyoxigraph: merge definitions with oxigraph package
Date: Sun, 07 Jun 2026 16:52:18 +0000
Message-ID: <529198.patch.d30aa5b0c80e@nixpkgs.nixlore.dev>
In-Reply-To: <529198@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198/commits/d30aa5b0c80e2be3ce8811634fa5544dec0c1f54
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607165218.82MxE_FudCNGBohuP7vsxc16lYxQEUQ6VdDO3t5pjeo@z>

---
 pkgs/by-name/ox/oxigraph/package.nix          | 54 +++++++++++++--
 .../python-modules/pyoxigraph/default.nix     | 68 -------------------
 pkgs/top-level/python-packages.nix            |  7 +-
 3 files changed, 53 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyoxigraph/default.nix

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index 7b0234d43853..6633b1f0c89c 100644
--- a/pkgs/by-name/ox/oxigraph/package.nix
+++ b/pkgs/by-name/ox/oxigraph/package.nix
@@ -1,19 +1,25 @@
 {
   lib,
-  rustPlatform,
+  apple-sdk_15,
+  enablePython ? false,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  python3Packages,
+  rustPlatform,
+  stdenv,
 }:
-
 let
   features = [
     "rustls-webpki"
     "geosparql"
     "rdf-12"
   ];
+  mkDerivation =
+    if enablePython then python3Packages.buildPythonPackage else rustPlatform.buildRustPackage;
 in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "oxigraph";
+mkDerivation (finalAttrs: {
+  pname = if enablePython then "pyoxigraph" else "oxigraph";
   version = "0.5.11";
 
   src = fetchFromGitHub {
@@ -24,19 +30,52 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-2+GTh77DDlCJGWRWUPZhSgD5l5VPu/N3JJ/4FaNUpUc=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) version src;
+    pname = "oxigraph";
+    hash = "sha256-2+GTh77DDlCJGWRWUPZhSgD5l5VPu/N3JJ/4FaNUpUc=";
+  };
+
+  pyproject = true;
+
+  buildInputs = lib.optionals (stdenv.hostPlatform.isDarwin && enablePython) [
+    apple-sdk_15
+  ];
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     installShellFiles
+  ]
+  ++ lib.optionals enablePython [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
   ];
 
-  buildAndTestSubdir = "cli";
+  buildAndTestSubdir = if enablePython then "python" else "cli";
   buildNoDefaultFeatures = true;
   buildFeatures = features;
 
+  nativeCheckInputs = lib.optionals enablePython [
+    python3Packages.pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "pyoxigraph" ];
+
+  disabledTests = [
+    "test_update_load"
+  ];
+
+  disabledTestPaths = [
+    # These require network access
+    "lints/test_spec_links.py"
+    "lints/test_debian_compatibility.py"
+    "oxrocksdb-sys/rocksdb/tools/block_cache_analyzer/block_cache_pysim_test.py"
+    "oxrocksdb-sys/rocksdb/tools"
+  ];
+
   # Man pages and autocompletion
-  postInstall = ''
+  postInstall = lib.optionals (!enablePython) ''
     MAN_DIR="$(find target/*/release -name man)"
     installManPage "$MAN_DIR"/*.1
     COMPLETE_DIR="$(find target/*/release -name complete)"
@@ -59,6 +98,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       astro
+      dadada
       tnias
       videl
     ];
diff --git a/pkgs/development/python-modules/pyoxigraph/default.nix b/pkgs/development/python-modules/pyoxigraph/default.nix
deleted file mode 100644
index c3a94d5aa2f6..000000000000
--- a/pkgs/development/python-modules/pyoxigraph/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  apple-sdk_15,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pkg-config,
-  pytestCheckHook,
-  rustPlatform,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "pyoxigraph";
-  pyproject = true;
-  version = "0.5.9";
-
-  src = fetchFromGitHub {
-    owner = "oxigraph";
-    repo = "oxigraph";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-I5NI1IoK+FPCmUUcLdyzBao7tuB8XIycPYQ6slYCtJc=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-QMbhtKoVa1fN6BQwAZfPelxCV5MCqodqpN7qHJs70KE=";
-  };
-
-  buildAndTestSubdir = "python";
-
-  nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
-    rustPlatform.cargoSetupHook
-    rustPlatform.maturinBuildHook
-  ];
-
-  dependencies = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pythonImportsCheck = [ "pyoxigraph" ];
-
-  disabledTests = [
-    "test_update_load"
-  ];
-
-  disabledTestPaths = [
-    # These require network access
-    "lints/test_spec_links.py"
-    "lints/test_debian_compatibility.py"
-    "oxrocksdb-sys/rocksdb/tools/block_cache_analyzer/block_cache_pysim_test.py"
-    "oxrocksdb-sys/rocksdb/tools"
-  ];
-
-  meta = {
-    description = "SPARQL graph database";
-    homepage = "https://github.com/oxigraph/oxigraph";
-    changelog = "https://github.com/oxigraph/oxigraph/releases/tag/${finalAttrs.src.tag}";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with lib.maintainers; [ dadada ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c759c0f95b1..2244e8769c4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16148,7 +16148,12 @@ self: super: with self; {
 
   pyowm = callPackage ../development/python-modules/pyowm { };
 
-  pyoxigraph = callPackage ../development/python-modules/pyoxigraph { };
+  pyoxigraph = toPythonModule (
+    pkgs.oxigraph.override {
+      enablePython = true;
+      python3Packages = self;
+    }
+  );
 
   pyoxipng = callPackage ../development/python-modules/pyoxipng { };
 
