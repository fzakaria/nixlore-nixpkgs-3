From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cappa: init at 0.33.0
Date: Tue, 22 Dec 2026 17:52:33 +0000
Message-ID: <606050.patch.0b6f96c88b73@nixpkgs.nixlore.dev>
In-Reply-To: <606050@nixpkgs.nixlore.dev>
References: <606050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606050/commits/0b6f96c88b73bc46b58ece651a55e63bd17c60cf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cappa/default.nix          | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/cappa/default.nix

diff --git a/pkgs/development/python-modules/cappa/default.nix b/pkgs/development/python-modules/cappa/default.nix
new file mode 100644
index 000000000000..6f5719425805
--- /dev/null
+++ b/pkgs/development/python-modules/cappa/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  rich,
+  typing-extensions,
+  type-lens,
+  attrs,
+  docutils,
+  docstring-parser,
+  pytestCheckHook,
+  pytest-markdown-docs,
+  sphinx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cappa";
+  version = "0.33.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DanCardin";
+    repo = "cappa";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pFveZVfrGGGw/pjxn9q5O08RCYnOGNAdykYXz5Y8GHQ=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    rich
+    typing-extensions
+    type-lens
+  ];
+
+  optional-dependencies = {
+    docstring = [ docstring-parser ];
+  };
+
+  nativeCheckInputs = [
+    attrs
+    docutils
+    pytestCheckHook
+    pytest-markdown-docs
+    # invocked by a used
+    sphinx
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  enabledTestPaths = [ "tests" ];
+
+  disabledTests = [
+    # extra trailing space
+    "test_line_wraps_correctly_with_terminal_escape_codes"
+  ];
+
+  pythonImportsCheck = [ "cappa" ];
+
+  meta = {
+    description = "Declarative CLI argument parser";
+    homepage = "https://github.com/DanCardin/cappa";
+    changelog = "https://github.com/DanCardin/cappa/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+})
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebf73c919f24..dfc85f5fab03 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2955,6 +2955,8 @@ self: super: with self; {
 
   canvasapi = callPackage ../development/python-modules/canvasapi { };
 
+  cappa = callPackage ../development/python-modules/cappa { };
+
   capstone = callPackage ../development/python-modules/capstone { inherit (pkgs) capstone; };
 
   capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
