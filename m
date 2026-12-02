From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.import-linter: init at 2.17
Date: Wed, 02 Dec 2026 21:10:34 +0000
Message-ID: <596810.patch.dbd6b23f3bcc@nixpkgs.nixlore.dev>
In-Reply-To: <596810@nixpkgs.nixlore.dev>
References: <596810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596810/commits/dbd6b23f3bccb4055dc26fd0185e4bb40206149d
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202211034.HBgACHshDz3cjuXc4WyHUskFQZUQ2AsjPmVXaYVCS8s@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/import-linter/default.nix  | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/import-linter/default.nix

diff --git a/pkgs/development/python-modules/import-linter/default.nix b/pkgs/development/python-modules/import-linter/default.nix
new file mode 100644
index 000000000000..3d326684761f
--- /dev/null
+++ b/pkgs/development/python-modules/import-linter/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  grimp,
+  hatchling,
+  nix-update-script,
+  pytestCheckHook,
+  pyyaml,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "import-linter";
+  version = "2.17";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "import-linter";
+    repo = "import-linter";
+    tag = "v${version}";
+    hash = "sha256-F1vBAsWqc+p3vwleARIQGc6W/C5rvCGbF5dbWxinXFM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    click
+    grimp
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pyyaml
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "tests" ];
+
+  disabledTestPaths = [
+    # Benchmarks need pytest-benchmark and only measure performance.
+    "tests/benchmarking"
+    # The UI tests need the optional [ui] dependencies (fastapi, uvicorn and
+    # httpx for fastapi.testclient). They also spawn the `import-linter`
+    # console script, which does not exist yet while checkPhase runs.
+    "tests/functional/test_ui.py"
+    "tests/unit/ui"
+  ];
+
+  pythonImportsCheck = [ "importlinter" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lint your Python architecture";
+    homepage = "https://github.com/import-linter/import-linter";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.fluffy-den ];
+    mainProgram = "lint-imports";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f7f7f5c1480..e914946172e7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8459,6 +8459,8 @@ self: super: with self; {
 
   import-expression = callPackage ../development/python-modules/import-expression { };
 
+  import-linter = callPackage ../development/python-modules/import-linter { };
+
   importlab = callPackage ../development/python-modules/importlab { };
 
   importlib-metadata = callPackage ../development/python-modules/importlib-metadata { };
