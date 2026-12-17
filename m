From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-sbom-backend: init at 0.1.1
Date: Thu, 17 Dec 2026 00:27:01 +0000
Message-ID: <603463.patch.ff85abc30797@nixpkgs.nixlore.dev>
In-Reply-To: <603463@nixpkgs.nixlore.dev>
References: <603463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603463/commits/ff85abc3079775d95539ed69e6899c5e7e7c7eec
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-sbom-backend/default.nix           | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-sbom-backend/default.nix

diff --git a/pkgs/development/python-modules/python-sbom-backend/default.nix b/pkgs/development/python-modules/python-sbom-backend/default.nix
new file mode 100644
index 000000000000..acb478e472f5
--- /dev/null
+++ b/pkgs/development/python-modules/python-sbom-backend/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  pytest-mock,
+  pytestCheckHook,
+  python-sbom,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-sbom-backend";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tox-dev";
+    repo = "python-sbom";
+    tag = "python-sbom-backend/${finalAttrs.version}";
+    hash = "sha256-4cHWuOm3nABz8Kx0XCG9GwZsdusHzFv17CMDZrwJvjc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python-sbom-backend";
+
+  build-system = [ uv-build ];
+
+  nativeCheckInputs = [
+    flit-core
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pytestFlags = [
+    "-p"
+    "no:cacheprovider"
+  ];
+
+  pythonImportsCheck = [ "python_sbom_backend" ];
+
+  meta = {
+    description = "Build backend for python-sbom";
+    homepage = "https://github.com/tox-dev/python-sbom";
+    license = lib.licenses.mit;
+    inherit (python-sbom.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..a2a3fe925863 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17621,6 +17621,8 @@ self: super: with self; {
 
   python-sbom = callPackage ../development/python-modules/python-sbom { inherit (pkgs) cmake; };
 
+  python-sbom-backend = callPackage ../development/python-modules/python-sbom-backend { };
+
   python-secp256k1-cardano = callPackage ../development/python-modules/python-secp256k1-cardano { };
 
   python-slugify = callPackage ../development/python-modules/python-slugify { };
