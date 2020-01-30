From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] pythonPackages.pyscf: init at 1.7.0
Date: Thu, 30 Jan 2020 16:03:39 +0000
Message-ID: <78872.patch.17030252ef9e@nixpkgs.nixlore.dev>
In-Reply-To: <78872@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872/commits/17030252ef9ee1f31e972ae097ddb44e2a5a4e9f
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python-based Simulations of Chemistry Framework.

Requirement for qiskit-aqua.
---
 .../python-modules/pyscf/default.nix          | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyscf/default.nix

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
new file mode 100644
index 000000000000..36465dfb9bbf
--- /dev/null
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -0,0 +1,67 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cmake
+, openblas
+, libcint
+, libxc
+, h5py
+, numpy
+, scipy
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "pyscf";
+  version = "1.7.0";
+
+  # must download from GitHub to get the Cmake & C source files
+  src = fetchFromGitHub {
+    owner = "pyscf";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0gdmc04nr699bq6gkw9isfzahj0k2gqhxnjg6gj9rybmglarkn15";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    libcint
+    libxc
+    openblas
+  ];
+  cmakeFlags = [
+    # disable rebuilding/downloading the required libraries
+    "-DBUILD_LIBCINT=0"
+    "-DBUILD_LIBXC=0"
+    "-DBUILD_XCFUN=0"
+  ];
+  dontUseCmakeConfigure = true;
+
+  propagatedBuildInputs = [
+    h5py
+    numpy
+    scipy
+  ];
+
+  PYSCF_INC_DIR = lib.strings.makeLibraryPath [ libcint libxc ];
+
+  pythonImportsCheck = [ "pyscf" ];
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    pytest ./pyscf/tools/test
+  '';
+
+  meta = with lib; {
+    description = "Python-based Simulations of Chemistry Framework";
+    longDescription = ''
+      PySCF is an open-source collection of electronic structure modules powered by Python.
+      The package aims to provide a simple, lightweight, and efficient platform
+      for quantum chemistry calculations and methodology development.
+    '';
+    homepage = "http://www.pyscf.org/";
+    downloadPage = "https://github.com/pyscf/pyscf/releases";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ drewrisinger ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04fd9e76192d..d6cadeed1ac3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5019,6 +5019,8 @@ in {
 
   pyqtgraph = callPackage ../development/python-modules/pyqtgraph { };
 
+  pyscf = callPackage ../development/python-modules/pyscf { };
+
   PyStemmer = callPackage ../development/python-modules/pystemmer {};
 
   # Missing expression?
