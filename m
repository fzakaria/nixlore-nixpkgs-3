From: "kevinchannon" <kevinchannon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tasktree: init at 1.6.0
Date: Wed, 30 Dec 2026 21:28:46 +0000
Message-ID: <609582.patch.50944516013f@nixpkgs.nixlore.dev>
In-Reply-To: <609582@nixpkgs.nixlore.dev>
References: <609582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609582/commits/50944516013fbd2c3b51cfcdf26c236e99eb9821
X-GitHub-Login: kevinchannon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
---
 pkgs/by-name/ta/tasktree/package.nix | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ta/tasktree/package.nix

diff --git a/pkgs/by-name/ta/tasktree/package.nix b/pkgs/by-name/ta/tasktree/package.nix
new file mode 100644
index 000000000000..33c6f39afdd0
--- /dev/null
+++ b/pkgs/by-name/ta/tasktree/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tasktree";
+  version = "1.6.0";
+  pyproject = true;
+
+  # The sources on GitHub have a placeholder in place of the version
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-s0Uj+RJrg5jD5sPwAPUPoFvBG2g8DwXhWRXhsGe5XYQ=";
+  };
+
+  build-system = with python3Packages; [ hatchling ];
+
+  dependencies = with python3Packages; [
+    click
+    colorama
+    jinja2
+    jsonschema
+    lsprotocol
+    pathspec
+    platformdirs
+    pygls
+    pyyaml
+    rich
+    tree-sitter
+    tree-sitter-yaml
+    typer
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  # The end-to-end tests need Docker, Nix or uv
+  enabledTestPaths = [
+    "tests/unit"
+    "tests/integration"
+  ];
+
+  disabledTests = [
+    # These check a source checkout, not an installed package
+    "test_a_source_or_editable_install_resolves_the_authored_copy"
+    "test_source_checkout_resolves_to_the_authored_copy"
+  ];
+
+  # Some tests run recipes that call tt
+  preCheck = ''
+    export PATH="$out/bin:$PATH"
+  '';
+
+  pythonImportsCheck = [
+    "tasktree"
+    "tasktree.lsp.server"
+  ];
+
+  meta = {
+    description = "Task automation tool with incremental execution";
+    homepage = "https://github.com/kevinchannon/tasktree";
+    changelog = "https://github.com/kevinchannon/tasktree/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kevinchannon ];
+    mainProgram = "tt";
+  };
+})
