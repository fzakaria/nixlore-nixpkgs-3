From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyoxigraph: merge definitions with oxigraph package
Date: Sun, 07 Jun 2026 16:52:18 +0000
Message-ID: <529198.patch.f9c508e1bfc9@nixpkgs.nixlore.dev>
In-Reply-To: <529198@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198/commits/f9c508e1bfc92ad1ace4f8c72fae225a5ae678af
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxigraph/package.nix          | 53 +++++++++++++--
 .../python-modules/pyoxigraph/default.nix     | 68 -------------------
 pkgs/top-level/python-packages.nix            |  7 +-
 3 files changed, 52 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyoxigraph/default.nix

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index d4512e897285..3ee44037fa37 100644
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
   version = "0.5.14";
 
   src = fetchFromGitHub {
@@ -24,19 +30,52 @@ rustPlatform.buildRustPackage (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-gxs9u81mfw5KD742c2xKa0SEWMJcsI2vKPN4z+o61A4=";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) version src;
+    pname = "oxigraph";
+    hash = "sha256-gxs9u81mfw5KD742c2xKa0SEWMJcsI2vKPN4z+o61A4=";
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
diff --git a/pkgs/development/python-modules/pyoxigraph/default.nix b/pkgs/development/python-modules/pyoxigraph/default.nix
deleted file mode 100644
index ed49513bc959..000000000000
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
-  version = "0.5.14";
-
-  src = fetchFromGitHub {
-    owner = "oxigraph";
-    repo = "oxigraph";
-    tag = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-Kg9n9d1tdZN6cZEVZcQl34IyU3jPITKhUpFupJM2EDQ=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-gxs9u81mfw5KD742c2xKa0SEWMJcsI2vKPN4z+o61A4=";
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
index 9d0d2e7f7884..3cb055f0e3bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16236,7 +16236,12 @@ self: super: with self; {
 
   pyowm = callPackage ../development/python-modules/pyowm { };
 
-  pyoxigraph = callPackage ../development/python-modules/pyoxigraph { };
+  pyoxigraph = toPythonModule (
+    pkgs.oxigraph.override {
+      enablePython = true;
+      python3Packages = self;
+    }
+  );
 
   pyoxipng = callPackage ../development/python-modules/pyoxipng { };
 
