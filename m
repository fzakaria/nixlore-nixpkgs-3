From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.appthreat-nyxstone: init at 0.3.5
Date: Tue, 29 Dec 2026 08:10:23 +0000
Message-ID: <608839.patch.eeffc9814e14@nixpkgs.nixlore.dev>
In-Reply-To: <608839@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839/commits/eeffc9814e1423c9328f64e82fe0d847c7b312c7
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../appthreat-nyxstone/default.nix            | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/appthreat-nyxstone/default.nix

diff --git a/pkgs/development/python-modules/appthreat-nyxstone/default.nix b/pkgs/development/python-modules/appthreat-nyxstone/default.nix
new file mode 100644
index 000000000000..ae282e26d0eb
--- /dev/null
+++ b/pkgs/development/python-modules/appthreat-nyxstone/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  libxml2,
+  llvmPackages,
+  nanobind_3,
+  pytestCheckHook,
+  python,
+  setuptools,
+  zlib,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "appthreat-nyxstone";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "AppThreat";
+    repo = "nyxstone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ySOmQGo+XVIKUbIiVzpjsTVhYHzB32205QCYycRRob0=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/bindings/python";
+
+  postPatch = ''
+    # setuptools rejects absolute paths in Extension(sources=...)
+    substituteInPlace setup.py \
+      --replace-fail \
+        'NANOBIND_LIB = os.path.join(nanobind.source_dir(), "nb_combined.cpp")' \
+        'NANOBIND_LIB = "nanobind-src/nb_combined.cpp"'
+  '';
+
+  preBuild = ''
+    cp -rL "$(${python.pythonOnBuildForHost.interpreter} -c 'import nanobind; print(nanobind.source_dir())')" nanobind-src
+  '';
+
+  build-system = [
+    nanobind_3
+    setuptools
+  ];
+
+  nativeBuildInputs = [
+    llvmPackages.llvm.dev
+  ];
+
+  buildInputs = [
+    libxml2
+    llvmPackages.llvm
+    zlib
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  postCheck = ''
+    ${python.interpreter} tests/smoke.py
+    ${python.interpreter} tests/test.py
+  '';
+
+  pythonImportsCheck = [
+    "nyxstone"
+    "nyxstone_cpp"
+  ];
+
+  meta = {
+    description = "Python bindings for the nyxstone assembler and disassembler with structured disassembly";
+    homepage = "https://github.com/AppThreat/nyxstone";
+    changelog = "https://github.com/AppThreat/nyxstone/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d0d2e7f7884..b3c1d576ed59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1289,6 +1289,11 @@ self: super: with self; {
 
   approvaltests = callPackage ../development/python-modules/approvaltests { };
 
+  appthreat-nyxstone = callPackage ../development/python-modules/appthreat-nyxstone {
+    inherit (pkgs) libxml2;
+    llvmPackages = pkgs.llvmPackages_23;
+  };
+
   appthreat-vulnerability-db =
     callPackage ../development/python-modules/appthreat-vulnerability-db
       { };
