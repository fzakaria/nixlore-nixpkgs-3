From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] python3Packages.pydantic-monty_1: init at 1.1.0
Date: Wed, 30 Sep 2026 16:36:40 +0000
Message-ID: <568727.patch.0e1c8b3d3526@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/0e1c8b3d3526ec560e2f8d2378a5a24df1f7beff
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163640.-f5fG7636013BRSgnG9p8baeK5N9-xTwWZMrCZ-Bltc@z>

---
 .../pydantic-monty-client/default.nix         | 88 +++++++++++++++++++
 .../pydantic-monty-runtime/default.nix        | 62 +++++++++++++
 .../pydantic-monty_1/default.nix              | 43 +++++++++
 pkgs/top-level/python-packages.nix            |  8 ++
 4 files changed, 201 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-monty-client/default.nix
 create mode 100644 pkgs/development/python-modules/pydantic-monty-runtime/default.nix
 create mode 100644 pkgs/development/python-modules/pydantic-monty_1/default.nix

diff --git a/pkgs/development/python-modules/pydantic-monty-client/default.nix b/pkgs/development/python-modules/pydantic-monty-client/default.nix
new file mode 100644
index 000000000000..edefb547c82f
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-monty-client/default.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  anyio,
+  aws-lc,
+  buildPythonPackage,
+  dirty-equals,
+  inline-snapshot,
+  opentelemetry-sdk,
+  pkg-config,
+  pydantic-monty-runtime,
+  pytest-examples,
+  pytest-pretty,
+  pytestCheckHook,
+  rustPlatform,
+  typing-extensions,
+  websockets,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-monty-client";
+  inherit (pydantic-monty-runtime)
+    version
+    src
+    cargoDeps
+    cargoRoot
+    ;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/crates/monty-python";
+
+  env = {
+    inherit (pydantic-monty-runtime.env) CARGO_TARGET_DIR;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  dependencies = [ typing-extensions ];
+
+  pytestFlags = [
+    "-Wignore::pytest.PytestRemovedIn10Warning"
+  ];
+
+  preCheck = ''
+    cd ../..
+  '';
+
+  # Avoid importing scripts/test_fixtures.py which replaces os.environ with a mock
+  enabledTestPaths = [
+    "crates/monty-python/tests"
+  ];
+
+  disabledTestPaths = [
+    # runs ruff from their crate inputs, but fails with lint checks
+    "crates/monty-python/tests/test_readme_examples.py"
+    # timing sensitive
+    "crates/monty-python/tests/test_threading.py::test_parallel_exec_ext_functions"
+  ];
+
+  nativeCheckInputs = [
+    anyio
+    dirty-equals
+    inline-snapshot
+    pydantic-monty-runtime
+    opentelemetry-sdk
+    pytest-examples
+    pytest-pretty
+    pytestCheckHook
+    websockets
+  ];
+
+  pythonImportsCheck = [ "pydantic_monty" ];
+
+  meta = {
+    description = "Python client for the Monty sandbox";
+    homepage = "https://github.com/pydantic/monty/tree/main/crates/monty-python";
+    changelog = "https://github.com/pydantic/monty/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    inherit (pydantic-monty-runtime.meta) maintainers;
+  };
+})
diff --git a/pkgs/development/python-modules/pydantic-monty-runtime/default.nix b/pkgs/development/python-modules/pydantic-monty-runtime/default.nix
new file mode 100644
index 000000000000..6c9bf36ee2be
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-monty-runtime/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  pkg-config,
+  pydantic-monty_1,
+  rustPlatform,
+  zstd,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-monty-runtime";
+  inherit (pydantic-monty_1) version src;
+  pyproject = true;
+
+  # `&mut Box<[T; N]>` is not `IntoIterator` with the packaged Rust,
+  # although upstream declares `rust-version = "1.96"`
+  postPatch = ''
+    substituteInPlace ../monty/src/modules/json/string_cache.rs \
+      --replace-fail \
+        "for entry in &mut inner.entries {" \
+        "for entry in inner.entries.iter_mut() {"
+  '';
+
+  cargoRoot = "../..";
+  sourceRoot = "${finalAttrs.src.name}/crates/monty-runtime";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      src
+      version
+      cargoRoot
+      sourceRoot
+      ;
+    hash = "sha256-kcL0aZ3U8ENQULVP3QBsQhBm+wSodLk0r3hw7HutubU=";
+  };
+
+  # The workspace root is outside of `sourceRoot`, hence not writable
+  env.CARGO_TARGET_DIR = "./target";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  nativeCheckInputs = [
+    rustPlatform.cargoCheckHook
+  ];
+
+  meta = {
+    description = "Monty CLI binary — spawned as worker subprocesses by pydantic-monty";
+    homepage = "https://github.com/pydantic/monty/blob/main/crates/monty-runtime";
+    changelog = "https://github.com/pydantic/monty/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    inherit (pydantic-monty_1.meta) maintainers;
+  };
+})
diff --git a/pkgs/development/python-modules/pydantic-monty_1/default.nix b/pkgs/development/python-modules/pydantic-monty_1/default.nix
new file mode 100644
index 000000000000..bab4988a7f10
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-monty_1/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pydantic-monty-client,
+  pydantic-monty-runtime,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-monty";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydantic";
+    repo = "monty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FqJIkEVmKeDWQyb/yrJ0+/2tZ1kCNe2Xc4r9UPgQptU=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/packages/pydantic-monty";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pydantic-monty-client
+    pydantic-monty-runtime
+  ];
+
+  # tests are in the subpackages
+  doCheck = false;
+
+  pythonImportsCheck = [ "pydantic_monty" ];
+
+  meta = {
+    description = "Monty, the Python sandbox: bindings plus the worker binary";
+    homepage = "https://github.com/pydantic/monty/tree/main/packages/pydantic-monty";
+    changelog = "https://github.com/pydantic/monty/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ squat ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2c6dd959c4bd..e4159658775a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15152,6 +15152,14 @@ self: super: with self; {
     inherit (pkgs) zstd;
   };
 
+  pydantic-monty-client = callPackage ../development/python-modules/pydantic-monty-client { };
+
+  pydantic-monty-runtime = callPackage ../development/python-modules/pydantic-monty-runtime {
+    inherit (pkgs) zstd;
+  };
+
+  pydantic-monty_1 = callPackage ../development/python-modules/pydantic-monty_1 { };
+
   pydantic-scim = callPackage ../development/python-modules/pydantic-scim { };
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
