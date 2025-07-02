From: "Peter3579" <170885528+Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slycot: init at 0.7.1
Date: Wed, 02 Jul 2025 11:53:23 +0000
Message-ID: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
In-Reply-To: <421765@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765/commits/164815bda4e0eada9c9a6fb12b9a11d6b17cf2ee
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/control/default.nix        |  4 +-
 .../python-modules/slycot/default.nix         | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 95 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/slycot/default.nix

diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
index 15d5c048ef43..0d0cb6d1dbbd 100644
--- a/pkgs/development/python-modules/control/default.nix
+++ b/pkgs/development/python-modules/control/default.nix
@@ -16,6 +16,7 @@
 
   # optional-dependencies
   cvxopt,
+  slycot,
 
   # tests
   numpydoc,
@@ -60,9 +61,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
-    # slycot is not in nixpkgs
-    # slycot = [ slycot ];
     cvxopt = [ cvxopt ];
+    slycot = [ slycot ];
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
new file mode 100644
index 000000000000..520989fed21b
--- /dev/null
+++ b/pkgs/development/python-modules/slycot/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  scikit-build-core,
+  setuptools-scm,
+
+  # nativeBuildInputs
+  cmake,
+  gfortran,
+  ninja,
+
+  # buildInputs
+  blas,
+  lapack,
+
+  # dependencies
+  numpy,
+
+  # tests
+  pytestCheckHook,
+  pytest-timeout,
+  scipy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slycot";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-control";
+    repo = "slycot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PAG7K4RF5fE+dF9WspvIxNXxJYW3KtKjSQlo/VNIJX0=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    scikit-build-core
+    setuptools-scm
+  ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    ninja
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytest-timeout
+    pytestCheckHook
+    scipy
+  ];
+
+  preCheck = ''
+    rm -rf slycot
+  '';
+
+  pytestFlags = [
+    "--pyargs"
+    "slycot"
+  ];
+
+  pythonImportsCheck = [ "slycot" ];
+
+  meta = {
+    description = "Python wrapper for included SLICOT Fortran library";
+    changelog = "https://github.com/python-control/slycot/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/python-control/slycot";
+    license = with lib.licenses; [
+      gpl2Only # slycot wrapper
+      bsd3 # Fortran SLICOT library
+      gpl3Plus # GPL-3.0 for the GCC-exception runtime parts
+      bsd2 # BSD-2-Clause for specific build utilities
+    ];
+    maintainers = with lib.maintainers; [ Peter3579 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..6137a6d1d255 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19793,6 +19793,8 @@ self: super: with self; {
 
   sly = callPackage ../development/python-modules/sly { };
 
+  slycot = callPackage ../development/python-modules/slycot { };
+
   smart-meter-texas = callPackage ../development/python-modules/smart-meter-texas { };
 
   smart-open = callPackage ../development/python-modules/smart-open { };
