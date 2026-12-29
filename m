From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.appthreat-nyxstone: init at 0.3.5
Date: Tue, 29 Dec 2026 08:10:23 +0000
Message-ID: <608839.patch.bf025371771a@nixpkgs.nixlore.dev>
In-Reply-To: <608839@nixpkgs.nixlore.dev>
References: <608839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608839/commits/bf025371771acaf11f69f7028b8c192fd8e2de17
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../appthreat-nyxstone/default.nix            | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  7 ++
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/appthreat-nyxstone/default.nix

diff --git a/pkgs/development/python-modules/appthreat-nyxstone/default.nix b/pkgs/development/python-modules/appthreat-nyxstone/default.nix
new file mode 100644
index 000000000000..bd1e49d45c36
--- /dev/null
+++ b/pkgs/development/python-modules/appthreat-nyxstone/default.nix
@@ -0,0 +1,71 @@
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
index 9d0d2e7f7884..32e45e008fde 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1289,6 +1289,13 @@ self: super: with self; {
 
   approvaltests = callPackage ../development/python-modules/approvaltests { };
 
+  appthreat-nyxstone =
+    callPackage ../development/python-modules/appthreat-nyxstone
+      {
+        inherit (pkgs) libxml2;
+        llvmPackages = pkgs.llvmPackages_23;
+      };
+
   appthreat-vulnerability-db =
     callPackage ../development/python-modules/appthreat-vulnerability-db
       { };
