From: "Farkas, Arnold" <arnold.farkas@worldquant.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.cvxpy: init at 1.0.25
Date: Mon, 17 Feb 2020 09:00:57 +0000
Message-ID: <80342.patch.aa02c0ed4c0b@nixpkgs.nixlore.dev>
In-Reply-To: <80342@nixpkgs.nixlore.dev>
References: <80342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80342/commits/aa02c0ed4c0bf1d6b16979021bf40ff7430a7c33
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cvxpy/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100755 pkgs/development/python-modules/cvxpy/default.nix

diff --git a/pkgs/development/python-modules/cvxpy/default.nix b/pkgs/development/python-modules/cvxpy/default.nix
new file mode 100755
index 000000000000..0938c95f5680
--- /dev/null
+++ b/pkgs/development/python-modules/cvxpy/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, ecos-python
+, multiprocess
+, nose
+, numpy
+, osqp-python
+, scipy
+, scs-python
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "cvxpy";
+  version = "1.0.25";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8535529ddb807067b0d59661dce1d9a6ddb2a218398a38ea7772328ad8a6ea13";
+  };
+
+  propagatedBuildInputs = [ ecos-python numpy multiprocess osqp-python scipy scs-python six ];
+
+  checkInputs = [ nose ];
+
+  checkPhase = ''
+    nosetests cvxpy 
+  '';
+ 
+  meta = with lib; {
+    description = "Embedded modeling language for convex optimization problems";
+    homepage = "https://github.com/cvxgrp/cvxpy";
+    license = licenses.asl20;
+    maintainers = [ maintainers.arnoldfarkas ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 90195c6a48a1..804f18b53593 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1878,6 +1878,8 @@ in {
 
   cvxopt = callPackage ../development/python-modules/cvxopt { };
 
+  cvxpy = callPackage ../development/python-modules/cvxpy { };
+  
   cycler = callPackage ../development/python-modules/cycler { };
 
   cysignals = callPackage ../development/python-modules/cysignals { };
