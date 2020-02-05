From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.arch: init at 4.11
Date: Wed, 05 Feb 2020 14:43:02 +0000
Message-ID: <79269.patch.8a3833d3305e@nixpkgs.nixlore.dev>
In-Reply-To: <79269@nixpkgs.nixlore.dev>
References: <79269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79269/commits/8a3833d3305e032fb3c41b7b258f19aa26c2fd57
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/arch/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100755 pkgs/development/python-modules/arch/default.nix

diff --git a/pkgs/development/python-modules/arch/default.nix b/pkgs/development/python-modules/arch/default.nix
new file mode 100755
index 000000000000..ad9d70e70b16
--- /dev/null
+++ b/pkgs/development/python-modules/arch/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, cython
+, matplotlib
+, numpy
+, property-cached
+, python
+, scipy
+, statsmodels
+, pandas
+, pytest 
+}:
+
+buildPythonPackage rec {
+  pname = "arch";
+  version = "4.11";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "a3d5cd9086e7c44638286fbe46a4688a3668ab79400a1712c3ce43490be0c3bb";
+  };
+
+  nativeBuildInputs = [ cython ];
+  propagatedBuildInputs = [ numpy property-cached python scipy statsmodels ];
+  
+  preBuild = ''
+    ${python.interpreter} setup.py build_ext -i
+  '';
+    
+  checkInputs = [ matplotlib pandas pytest ];
+
+  # scipy.optimize has been changed in 1.4 which broke test_convergence_warning
+  checkPhase = ''
+    pytest arch/tests -k 'not test_convergence_warning'
+  '';
+
+  meta = with lib; {
+    description = "Autoregressive Conditional Heteroskedasticity";
+    homepage = "https://github.com/bashtage/arch";
+    license = licenses.ncsa;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 148990650dd2..837faa46f0ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -183,6 +183,8 @@ in {
 
   arrayqueues = callPackage ../development/python-modules/arrayqueues { };
 
+  arch = callPackage ../development/python-modules/arch { };
+
   aresponses = callPackage ../development/python-modules/aresponses { };
 
   argon2_cffi = callPackage ../development/python-modules/argon2_cffi { };
