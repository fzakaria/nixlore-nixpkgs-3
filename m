From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] pyproject-fmt: init at 2.31.6
Date: Mon, 28 Dec 2026 00:55:53 +0000
Message-ID: <608285.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/fa031e4ddb98b5311b40e0d87a2787f5e3d94057
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/py/pyproject-fmt/package.nix | 95 +++++++++++++++++++++++
 1 file changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/py/pyproject-fmt/package.nix

diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
new file mode 100644
index 000000000000..a1970167b8db
--- /dev/null
+++ b/pkgs/by-name/py/pyproject-fmt/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+  runCommand,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pyproject-fmt";
+  version = "2.31.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tox-dev";
+    repo = "toml-fmt";
+    tag = "pyproject-fmt/${finalAttrs.version}";
+    hash = "sha256-CD3dheBT7NSTBwO2NixrXNO/tzh1rn4JOew4brTcjBE=";
+  };
+
+  # patch in import from vendored toml-fmt-common
+  postPatch = ''
+    substituteInPlace \
+      pyproject-fmt/src/pyproject_fmt/__main__.py \
+      pyproject-fmt/src/pyproject_fmt/_lib.pyi \
+      --replace-fail \
+        "from toml_fmt_common import" \
+        "from pyproject_fmt._vendor.toml_fmt_common import"
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-AJZAzhq72z3covxCxF/3In1IIFiUhQg1iNNYJDrZiwY=";
+  };
+
+  buildAndTestSubdir = "pyproject-fmt";
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  # install vendored toml-fmt-common
+  postInstall = ''
+    vendor="$out/${python3Packages.python.sitePackages}/pyproject_fmt/_vendor"
+    mkdir -p "$vendor"
+    touch "$vendor/__init__.py"
+    cp -r toml-fmt-common/src/toml_fmt_common "$vendor/"
+  '';
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ]
+  ++ (with python3Packages; [
+    pytestCheckHook
+    pytest-mock
+    trove-classifiers
+  ]);
+
+  enabledTestPaths = [ "pyproject-fmt/tests" ];
+
+  # imports maturin as a python module
+  disabledTestPaths = [ "pyproject-fmt/tests/test_build_backend.py" ];
+
+  disabledTests = [
+    "test_help_names_the_program[as-a-script]"
+  ];
+
+  pythonImportsCheck = [ "pyproject_fmt" ];
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version-regex=pyproject-fmt/(.*)" ]; };
+
+    tests.format =
+      runCommand "pyproject-fmt-test-format" { nativeBuildInputs = [ finalAttrs.finalPackage ]; }
+        ''
+          printf '[project]\nname="demo"\nversion="1.0.0"\n' > pyproject.toml
+          pyproject-fmt pyproject.toml || [ $? -eq 1 ]
+          grep -Fqx 'name = "demo"' pyproject.toml
+          pyproject-fmt --check pyproject.toml
+          touch $out
+        '';
+  };
+
+  meta = {
+    description = "Format your pyproject.toml file";
+    homepage = "https://github.com/tox-dev/toml-fmt/tree/main/pyproject-fmt";
+    changelog = "https://github.com/tox-dev/toml-fmt/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ josh ];
+    mainProgram = "pyproject-fmt";
+  };
+})
