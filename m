From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.pytest-openfiles: init at 0.2.0
Date: Thu, 01 Mar 2018 18:37:15 +0000
Message-ID: <36180.patch.c2e15478ecc6@nixpkgs.nixlore.dev>
In-Reply-To: <36180@nixpkgs.nixlore.dev>
References: <36180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36180/commits/c2e15478ecc69813ba945c842b47e9cec49ab85a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-openfiles/default.nix              | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-openfiles/default.nix

diff --git a/pkgs/development/python-modules/pytest-openfiles/default.nix b/pkgs/development/python-modules/pytest-openfiles/default.nix
new file mode 100644
index 000000000000..36553e7380f1
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-openfiles/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, fetchPypi, pytest, psutil }:
+
+buildPythonPackage rec {
+  pname = "pytest-openfiles";
+  version = "0.2.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "254d8a4326fa60c2532419c44932d529fb7172616ff126b154a09907d398d0b2";
+  };
+
+  propagatedBuildInputs = [ pytest psutil ];
+
+  checkPhase = ''
+    py.test --open-files
+  '';
+
+  meta = with lib; {
+    description = "Pytest plugin for detecting inadvertent open file handles";
+    homepage = https://github.com/astropy/pytest-openfiles;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e668e7cff0c1..16f206490dfb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3265,6 +3265,8 @@ in {
 
   pytest-mock = callPackage ../development/python-modules/pytest-mock { };
 
+  pytest-openfiles = callPackage ../development/python-modules/pytest-openfiles { };
+
   pytest-remotedata = callPackage ../development/python-modules/pytest-remotedata { };
 
   pytest-timeout = callPackage ../development/python-modules/pytest-timeout { };
