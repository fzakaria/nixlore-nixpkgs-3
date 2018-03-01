From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.pytest-remotedata: init at 0.2.0
Date: Thu, 01 Mar 2018 18:37:14 +0000
Message-ID: <36180.patch.76b3a0c381d4@nixpkgs.nixlore.dev>
In-Reply-To: <36180@nixpkgs.nixlore.dev>
References: <36180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36180/commits/76b3a0c381d44bded6cc2c9dd1a5ffff1022e25f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-remotedata/default.nix             | 22 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-remotedata/default.nix

diff --git a/pkgs/development/python-modules/pytest-remotedata/default.nix b/pkgs/development/python-modules/pytest-remotedata/default.nix
new file mode 100644
index 000000000000..4d4dee3889d1
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-remotedata/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildPythonPackage, fetchPypi, six, pytest }:
+
+buildPythonPackage rec {
+  pname = "pytest-remotedata";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8ee2212818d89653132a7ffea0fb219eb2b00ecabc43f4d84f12e1fdf4853234";
+  };
+
+  propagatedBuildInputs = [ six pytest ];
+
+  # network access
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Pytest plugin for controlling remote data access";
+    homepage = https://github.com/astropy/pytest-remotedata;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 78fe004ad762..e668e7cff0c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3265,6 +3265,8 @@ in {
 
   pytest-mock = callPackage ../development/python-modules/pytest-mock { };
 
+  pytest-remotedata = callPackage ../development/python-modules/pytest-remotedata { };
+
   pytest-timeout = callPackage ../development/python-modules/pytest-timeout { };
 
   pytest-warnings = callPackage ../development/python-modules/pytest-warnings { };
