From: "charps" <charps@charps.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dedalus: init at 3.0.5
Date: Thu, 10 Dec 2026 07:28:17 +0000
Message-ID: <600199.patch.b9e36fd2293a@nixpkgs.nixlore.dev>
In-Reply-To: <600199@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199/commits/b9e36fd2293a985e8d0b1af22742a9806498d3f0
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Sonnet 5.5
---
 .../python-modules/dedalus/default.nix        | 120 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/development/python-modules/dedalus/default.nix

diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
new file mode 100644
index 000000000000..92bff020ab94
--- /dev/null
+++ b/pkgs/development/python-modules/dedalus/default.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+
+  # Non-python deps
+  mpi,
+  fftwMpi,
+  llvmPackages,
+
+  # Build-time deps
+  cython,
+  setuptools,
+
+  # Runtime deps
+  docopt,
+  h5py,
+  matplotlib,
+  numexpr,
+  scipy,
+  xarray,
+
+  # Build- & runtime deps
+  mpi4py,
+  numpy,
+
+  # Test-runner deps
+  pytestCheckHook,
+  pytest-xdist,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dedalus";
+  version = "3.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DedalusProject";
+    repo = "dedalus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/XooCYiA2NdPS9Djzwe4SymPnZNNpfYoGHKxd68kSmc=";
+  };
+
+  env = {
+    FFTW_PATH = "${lib.getDev fftwMpi}";
+    MPI_PATH = "${lib.getDev mpi}";
+  };
+
+  preBuild = ''
+    export CC="${lib.getDev mpi}/bin/mpicc";
+  '';
+
+  buildInputs = [
+    mpi
+    fftwMpi
+  ]
+  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  build-system = [
+    cython
+    mpi4py
+    numpy
+    setuptools
+  ];
+
+  dependencies = [
+    docopt
+    # NOTE: Supposed to use h5py with parallel HDF5 (MPI), but nixpkgs' h5py uses serial HDF (no MPI), so distributed/multi-process file output may not work.
+    h5py
+    matplotlib
+    mpi4py
+    numexpr
+    numpy
+    scipy
+    xarray
+  ];
+
+  pythonRemoveDeps = [
+    "py"
+    "pytest"
+    "pytest-benchmark"
+    "pytest-cov"
+    "pytest-xdist"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+  ];
+
+  # https://github.com/NixOS/nixpkgs/issues/255262
+  # detecting source dir as a python package confuses pytest
+  preCheck = ''
+    rm dedalus/__init__.py
+  '';
+
+  enabledTestPaths = [ "dedalus/tests" ];
+
+  disabledTests = [
+    # https://github.com/DedalusProject/dedalus/blob/ca3efc14e17c4e6f602d7408f34186e043d82cb3/dedalus/tests/__init__.py#L14
+    "test_spherical_ncc.py"
+    "test_cylinder_ncc.py"
+  ];
+
+  pythonImportsCheck = [ "dedalus" ];
+
+  meta = {
+    description = "Flexible framework for solving PDEs with modern spectral methods";
+    longDescription = ''
+      Dedalus is a flexible framework for solving partial differential equations using modern spectral methods.
+      The code is open-source and developed by a team of researchers studying astrophysical, geophysical, and biological fluid dynamics.
+    '';
+    homepage = "https://dedalus-project.org/";
+    changelog = "https://github.com/DedalusProject/dedalus/releases/tag/${finalAttrs.src.tag}";
+    downloadPage = "https://github.com/DedalusProject/dedalus";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ charps ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62caea454682..69aa1747641c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4336,6 +4336,8 @@ self: super: with self; {
 
   decorator = callPackage ../development/python-modules/decorator { };
 
+  dedalus = callPackage ../development/python-modules/dedalus { };
+
   dedupe = callPackage ../development/python-modules/dedupe { };
 
   dedupe-levenshtein-search = callPackage ../development/python-modules/dedupe-levenshtein-search { };
