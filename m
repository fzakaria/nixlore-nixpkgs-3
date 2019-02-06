From: "James D. Trotter" <james@simula.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] pythonPackages.petsc4py: init at 3.10.1
Date: Wed, 06 Feb 2019 19:27:02 +0000
Message-ID: <55358.patch.07b91c662a10@nixpkgs.nixlore.dev>
In-Reply-To: <55358@nixpkgs.nixlore.dev>
References: <55358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55358/commits/07b91c662a10eb5841077d719b1f6ed65c6e083d
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/petsc4py/default.nix       | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/petsc4py/default.nix

diff --git a/pkgs/development/python-modules/petsc4py/default.nix b/pkgs/development/python-modules/petsc4py/default.nix
new file mode 100644
index 000000000000..4d6c33d38404
--- /dev/null
+++ b/pkgs/development/python-modules/petsc4py/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchPypi
+, python
+, buildPythonPackage
+, cython
+, numpy
+, petsc
+, openmpi
+, openssh
+, mpi4py
+, pytest }:
+
+buildPythonPackage rec {
+  pname = "petsc4py";
+  version = "3.10.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "094hcnran0r2z1wlvmjswsz3ski1m9kqrl5l0ax8jjhnk55x0flh";
+  };
+
+  PETSC_DIR = "${petsc}";
+
+  setupPyBuildFlags = [ "build_src --force" ];
+
+  buildInputs = [
+    cython
+    numpy
+    openssh
+    mpi4py
+  ];
+
+  propagatedBuildInputs = [
+    petsc
+    openmpi
+  ];
+
+  checkInputs = [ pytest ];
+
+  meta = {
+    description = "Python bindings for PETSc, the Portable, Extensible Toolkit for Scientific Computation";
+    homepage = https://bitbucket.org/petsc/petsc4py;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jamtrott ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63d3e962b236..6d594962d841 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -532,6 +532,8 @@ in {
 
   perf = callPackage ../development/python-modules/perf { };
 
+  petsc4py = callPackage ../development/python-modules/petsc4py { };
+
   phonopy = callPackage ../development/python-modules/phonopy { };
 
   pims = callPackage ../development/python-modules/pims { };
