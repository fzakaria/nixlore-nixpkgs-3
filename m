From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-ty: init at 0.4.0
Date: Mon, 28 Dec 2026 16:51:12 +0000
Message-ID: <608575.patch.c78424d820a9@nixpkgs.nixlore.dev>
In-Reply-To: <608575@nixpkgs.nixlore.dev>
References: <608575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608575/commits/c78424d820a9e7926eea53cb2a1657624d946d91
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-ty/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-ty/default.nix

diff --git a/pkgs/development/python-modules/pytest-ty/default.nix b/pkgs/development/python-modules/pytest-ty/default.nix
new file mode 100644
index 000000000000..71f2b36335f8
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-ty/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  uv-build,
+
+  # dependencies
+  pytest,
+  ty,
+
+  # tests
+  pytestCheckHook,
+  pytest-cov,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytest-ty";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "boidolr";
+    repo = "pytest-ty";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DF9hyUGjY7YhNrDMLSIcPPyPOPeeQ+R39adk652PZ5A=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    pytest
+    ty
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov
+  ];
+
+  pythonImportsCheck = [ "pytest_ty" ];
+
+  meta = {
+    description = "Pytest plugin to run the ty type checker";
+    homepage = "https://github.com/boidolr/pytest-ty";
+    changelog = "https://github.com/boidolr/pytest-ty/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ berquist ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..43e49f7d9d72 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17219,6 +17219,8 @@ self: super: with self; {
 
   pytest-twisted = callPackage ../development/python-modules/pytest-twisted { };
 
+  pytest-ty = callPackage ../development/python-modules/pytest-ty { };
+
   pytest-unmagic = callPackage ../development/python-modules/pytest-unmagic { };
 
   pytest-unordered = callPackage ../development/python-modules/pytest-unordered { };
