From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.osqp-python: init at 0.6.1
Date: Mon, 17 Feb 2020 09:00:55 +0000
Message-ID: <80342.patch.e9fd83c02c49@nixpkgs.nixlore.dev>
In-Reply-To: <80342@nixpkgs.nixlore.dev>
References: <80342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80342/commits/e9fd83c02c4950d3cc0d51b0b03524143072ee76
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/osqp-python/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100755 pkgs/development/python-modules/osqp-python/default.nix

diff --git a/pkgs/development/python-modules/osqp-python/default.nix b/pkgs/development/python-modules/osqp-python/default.nix
new file mode 100755
index 000000000000..5801c487061a
--- /dev/null
+++ b/pkgs/development/python-modules/osqp-python/default.nix
@@ -0,0 +1,36 @@
+{ lib, buildPythonPackage, fetchPypi, cmake, future, numpy, python, pytest, scipy }:
+
+buildPythonPackage rec {
+  pname = "osqp";
+  version = "0.6.1";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "47b17996526d6ecdf35cfaead6e3e05d34bc2ad48bcb743153cefe555ecc0e8c";
+  };
+  
+  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [ future numpy scipy ];
+  dontUseCmakeConfigure = true;
+  
+  # deselect mkl_pardiso_tests: raises WorkspaceAllocationError in setup
+  patchPhase = ''
+    substituteInPlace module/tests/mkl_pardiso_test.py --replace \
+      "class mkl_pardiso_tests(unittest.TestCase):" \
+      "@unittest.skip('raises WorkspaceAllocationError')
+    class mkl_pardiso_tests(unittest.TestCase):"
+  '';
+  
+  checkInputs = [ pytest ];
+  
+  checkPhase = ''
+    pytest module/tests -k 'not mkl_paradiso_tests'
+  '';
+  
+  meta = with lib; {
+    description = "Python wrapper for OSQP, the Operator Splitting QP Solver";
+    homepage = "https://github.com/oxfordcontrol/osqp-python";
+    license = licenses.asl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f49babfa8c89..f4b2efb3ae9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -926,6 +926,8 @@ in {
 
   osmnx = callPackage ../development/python-modules/osmnx { };
 
+  osqp-python = callPackage ../development/python-modules/osqp-python { };
+
   outcome = callPackage ../development/python-modules/outcome {};
 
   ovito = toPythonModule (pkgs.libsForQt5.callPackage ../development/python-modules/ovito {
