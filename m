From: "Alex Kholodniak" <alexandrkholodniak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.langdetect-rs: init at 0.1.1
Date: Sun, 27 Dec 2026 16:38:21 +0000
Message-ID: <608126.patch.ee989eec2151@nixpkgs.nixlore.dev>
In-Reply-To: <608126@nixpkgs.nixlore.dev>
References: <608126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608126/commits/ee989eec21518840d5506ccbb03027aceddeb1f5
X-GitHub-Login: kholdrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/langdetect-rs/default.nix  | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/langdetect-rs/default.nix

diff --git a/pkgs/development/python-modules/langdetect-rs/default.nix b/pkgs/development/python-modules/langdetect-rs/default.nix
new file mode 100644
index 000000000000..c19bb69a3796
--- /dev/null
+++ b/pkgs/development/python-modules/langdetect-rs/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  hypothesis,
+  langdetect,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "langdetect-rs";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SyntaxSpirits";
+    repo = "langdetect-rs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-X/HnA3Kf+20RY7hL7ba6IH+CKtkkxSZ3UVBAvUHts5Y=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-bO9BF+4G+jbT1u3RNxns01esHZgrVKUfgalJfdPvN70=";
+  };
+
+  buildAndTestSubdir = "bindings/python";
+
+  nativeBuildInputs = [ rustPlatform.cargoSetupHook ];
+
+  build-system = [ rustPlatform.maturinBuildHook ];
+
+  nativeCheckInputs = [
+    hypothesis
+    langdetect
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "bindings/python/tests" ];
+
+  pythonImportsCheck = [ "langdetect_rs" ];
+
+  meta = {
+    description = "Drop-in replacement for langdetect implemented in Rust";
+    homepage = "https://github.com/SyntaxSpirits/langdetect-rs";
+    changelog = "https://github.com/SyntaxSpirits/langdetect-rs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kholdrex ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16ac5c4399ed..3e4447f66df2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9623,6 +9623,8 @@ self: super: with self; {
 
   langdetect = callPackage ../development/python-modules/langdetect { };
 
+  langdetect-rs = callPackage ../development/python-modules/langdetect-rs { };
+
   langfuse = callPackage ../development/python-modules/langfuse { };
 
   langgraph = callPackage ../development/python-modules/langgraph { };
