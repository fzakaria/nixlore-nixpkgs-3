From: "bkaba" <bkaba@foo.bar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pdf-inspector: init at 1.27.0
Date: Tue, 29 Dec 2026 18:11:49 +0000
Message-ID: <609046.patch.27830121d12d@nixpkgs.nixlore.dev>
In-Reply-To: <609046@nixpkgs.nixlore.dev>
References: <609046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609046/commits/27830121d12de5b209b7d91ac5435e3ac54eb163
X-GitHub-Login: banderlog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pdf-inspector/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdf-inspector/default.nix

diff --git a/pkgs/development/python-modules/pdf-inspector/default.nix b/pkgs/development/python-modules/pdf-inspector/default.nix
new file mode 100644
index 000000000000..a12fa1c0bf8a
--- /dev/null
+++ b/pkgs/development/python-modules/pdf-inspector/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  rustPlatform,
+  pkg-config,
+  oniguruma,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pdf-inspector";
+  version = "1.27.0";
+  pyproject = true;
+
+  # The GitHub tag omits Cargo.lock; Maturin includes it in the PyPI sdist.
+  src = fetchPypi {
+    pname = "pdf_inspector";
+    inherit (finalAttrs) version;
+    hash = "sha256-nMZTZkZeoWBAOSfXamq/G5gNcz7LZFMednmpLS506rA=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-cYes6YqhWWb+QzMB96OvdQYaXSm3Oty7mzkUHFmBQyg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+  buildInputs = [ oniguruma ];
+
+  pythonImportsCheck = [ "pdf_inspector" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "PDF inspection, classification and text extraction for Python";
+    homepage = "https://github.com/firecrawl/pdf-inspector";
+    changelog = "https://github.com/firecrawl/pdf-inspector/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ banderlog ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5001b8069b8e..d15a4aa833f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13719,6 +13719,8 @@ self: super: with self; {
 
   pdbfixer = callPackage ../development/python-modules/pdbfixer { };
 
+  pdf-inspector = callPackage ../development/python-modules/pdf-inspector { };
+
   pdf-oxide = callPackage ../development/python-modules/pdf-oxide { };
 
   pdf2docx = callPackage ../development/python-modules/pdf2docx { };
