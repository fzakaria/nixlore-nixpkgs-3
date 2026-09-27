From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.markdown-to-confluence: init at 0.6.5
Date: Sun, 27 Sep 2026 18:36:03 +0000
Message-ID: <567590.patch.d9f3b52f1fab@nixpkgs.nixlore.dev>
In-Reply-To: <567590@nixpkgs.nixlore.dev>
References: <567590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567590/commits/d9f3b52f1fabfe01d596537bff81c5cddbe11e29
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927183603.L9sZUtsH5lglnxzzj0a61Tv1v7grHr64OiDgW_e1Y7s@z>

Diff: https://github.com/hunyadi/md2conf/compare/0.6.4...0.6.5

Assisted-by: OpenCode (GPT 6.1 Terra)
---
 .../markdown-to-confluence/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/python-modules/markdown-to-confluence/default.nix

diff --git a/pkgs/development/python-modules/markdown-to-confluence/default.nix b/pkgs/development/python-modules/markdown-to-confluence/default.nix
new file mode 100644
index 000000000000..7a9a790a5ca2
--- /dev/null
+++ b/pkgs/development/python-modules/markdown-to-confluence/default.nix
@@ -0,0 +1,68 @@
+{
+  buildPythonPackage,
+  cattrs,
+  fetchFromGitHub,
+  lib,
+  lxml,
+  markdown,
+  pathspec,
+  pymdown-extensions,
+  pytestCheckHook,
+  pyyaml,
+  requests,
+  setuptools,
+  truststore,
+  versionCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "markdown-to-confluence";
+  version = "0.6.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hunyadi";
+    repo = "md2conf";
+    tag = finalAttrs.version;
+    hash = "sha256-XVmy9In/f10ng9Cv18F0HlGkqk7zbq+UP0U+JSKxcZk=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cattrs
+    lxml
+    markdown
+    pathspec
+    pymdown-extensions
+    pyyaml
+    requests
+    truststore
+  ];
+
+  pythonRelaxDeps = [
+    "lxml" # nixpkgs has 6.1.3; upstream requires >=6.2
+    "pymdown-extensions" # https://github.com/NixOS/nixpkgs/pull/571450
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+
+  disabledTestPaths = [
+    # Requires credentials and a live Confluence instance.
+    "integration_tests"
+  ];
+
+  pythonImportsCheck = [ "md2conf" ];
+
+  meta = {
+    description = "Publish Markdown files to Confluence wiki";
+    homepage = "https://github.com/hunyadi/md2conf";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ attila ];
+    mainProgram = "md2conf";
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1b9a3547c45..72ccd37be40f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2069,6 +2069,8 @@ with pkgs;
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
+  markdown-to-confluence = with python3Packages; toPythonApplication markdown-to-confluence;
+
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
   mhonarc = perlPackages.MHonArc;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 334d9b1bb3e5..b17e0d3d8f4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10808,6 +10808,8 @@ self: super: with self; {
 
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };
 
+  markdown-to-confluence = callPackage ../development/python-modules/markdown-to-confluence { };
+
   markdown2 = callPackage ../development/python-modules/markdown2 { };
 
   markdownify = callPackage ../development/python-modules/markdownify { };
