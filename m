From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.pytest-doctestplus: init att 0.1.2
Date: Thu, 01 Mar 2018 18:37:13 +0000
Message-ID: <36180.patch.2736e9f41b22@nixpkgs.nixlore.dev>
In-Reply-To: <36180@nixpkgs.nixlore.dev>
References: <36180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36180/commits/2736e9f41b2288eef420d93e78825877b622bf6d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-doctestplus/default.nix            | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-doctestplus/default.nix

diff --git a/pkgs/development/python-modules/pytest-doctestplus/default.nix b/pkgs/development/python-modules/pytest-doctestplus/default.nix
new file mode 100644
index 000000000000..23565c446b9e
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-doctestplus/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi, six, pytest, numpy }:
+
+buildPythonPackage rec {
+  pname = "pytest-doctestplus";
+  version = "0.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07672d4a6950d5f5ad48648edd30663be9770435af5baa6c692810c39e0f6648";
+  };
+
+  propagatedBuildInputs = [ six pytest numpy ];
+
+  checkPhase = ''
+    py.test --doctest-plus --doctest-rst
+  '';
+
+  meta = with lib; {
+    description = "Pytest plugin with advanced doctest features";
+    homepage = https://github.com/astropy/pytest-doctestplus;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb689085574c..78fe004ad762 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3206,6 +3206,8 @@ in {
 
   pytest-django = callPackage ../development/python-modules/pytest-django { };
 
+  pytest-doctestplus = callPackage ../development/python-modules/pytest-doctestplus { };
+
   pytest-fixture-config = buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "pytest-fixture-config";
