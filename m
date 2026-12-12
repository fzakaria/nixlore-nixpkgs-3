From: "Dr. Jonathan Berrisch" <Jonathan@Berrisch.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.secretspec: init at 0.22.0
Date: Sat, 12 Dec 2026 13:32:28 +0000
Message-ID: <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
In-Reply-To: <601349@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349/commits/d6b1eb098bf2592734e8f56a823f7ade23e927b3
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/secretspec/default.nix     | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/secretspec/default.nix

diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
new file mode 100644
index 000000000000..8bd4e9fde8d8
--- /dev/null
+++ b/pkgs/development/python-modules/secretspec/default.nix
@@ -0,0 +1,74 @@
+{
+  fetchFromGitHub,
+  lib,
+  buildPythonPackage,
+  rustPlatform,
+  pkg-config,
+  pytestCheckHook,
+  aws-lc,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "secretspec";
+  version = "0.22.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cachix";
+    repo = "secretspec";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-87nFqYWoIu9G5gdzIkH/AsrF/cHDk6O4KG3UvFzduXw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/secretspec-py";
+  cargoRoot = "..";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      sourceRoot
+      cargoRoot
+      ;
+    hash = "sha256-4i5JNtH/jpWtzfhp0+TkZCBkPbfLtTjmGG1mzJdy8zo=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  env.CARGO_TARGET_DIR = "./target";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    cd tests
+  '';
+
+  # The installed wheel already contains the extension. The upstream conftest
+  # rebuilds it with `maturin develop`, which is only needed for source trees.
+  pytestFlags = [
+    "--noconftest"
+  ];
+
+  pythonImportsCheck = [
+    "secretspec"
+  ];
+
+  meta = {
+    description = "Python bindings for SecretSpec, a declarative secrets manager";
+    homepage = "https://github.com/cachix/secretspec";
+    changelog = "https://github.com/cachix/secretspec/blob/main/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ berrij ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbdcd2a07b33..0efcda3fc9be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19236,6 +19236,8 @@ self: super: with self; {
 
   secp256k1 = callPackage ../development/python-modules/secp256k1 { inherit (pkgs) secp256k1; };
 
+  secretspec = callPackage ../development/python-modules/secretspec { };
+
   secretstorage = callPackage ../development/python-modules/secretstorage { };
 
   sectools = callPackage ../development/python-modules/sectools { };
