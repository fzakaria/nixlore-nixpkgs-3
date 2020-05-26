From: "Christian Albrecht" <christian.albrecht@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Extend python test with site-packages import
Date: Tue, 26 May 2020 19:46:57 +0000
Message-ID: <88970.patch.bb9c943db998@nixpkgs.nixlore.dev>
In-Reply-To: <88970@nixpkgs.nixlore.dev>
References: <88970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88970/commits/bb9c943db99850b30abebfdbbfe7319b63784072
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To aid those who want to support python.withPackages to be able to
import from site-packages inside venv or virtualenv
---
 pkgs/development/interpreters/python/tests.nix       | 12 +++++++++---
 .../python/tests/site-pkg-python/default.nix         |  9 +++++++++
 .../python/tests/site-pkg-python/setup.py            |  6 ++++++
 .../site-pkg-python/site_pkg_python/__init__.py      |  0
 .../tests/site-pkg-python/site_pkg_python/success.py |  1 +
 .../interpreters/python/tests/test_python.py         |  6 ++++++
 6 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/tests/site-pkg-python/default.nix
 create mode 100644 pkgs/development/interpreters/python/tests/site-pkg-python/setup.py
 create mode 100644 pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/__init__.py
 create mode 100644 pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/success.py

diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
index 03a3b9537090..a2b0d8b94ab5 100644
--- a/pkgs/development/interpreters/python/tests.nix
+++ b/pkgs/development/interpreters/python/tests.nix
@@ -8,8 +8,14 @@
 let
   envs = let
     inherit python;
-    pythonEnv = python.withPackages(ps: with ps; [ ]);
-    pythonVirtualEnv = python.withPackages(ps: with ps; [ virtualenv ]);
+    pythonWithSitePackage = python.override {
+      packageOverrides = (self: super: {
+        site-pkg-python = super.callPackage ./tests/site-pkg-python {};
+      });
+      self = python;
+    };
+    pythonEnv = pythonWithSitePackage.withPackages(ps: with ps; [ site-pkg-python ]);
+    pythonVirtualEnv = pythonWithSitePackage.withPackages(ps: with ps; [ site-pkg-python virtualenv ]);
   in {
     # Plain Python interpreter
     plain = rec {
@@ -25,7 +31,7 @@ let
       env = runCommand "${python.name}-virtualenv" {} ''
         ${pythonVirtualEnv.interpreter} -m virtualenv $out
       '';
-      interpreter = "${env}/bin/${python.executable}";
+      interpreter = "${env}/bin/${pythonVirtualEnv.executable}";
       is_venv = "False";
       is_nixenv = "True";
       is_virtualenv = "True";
diff --git a/pkgs/development/interpreters/python/tests/site-pkg-python/default.nix b/pkgs/development/interpreters/python/tests/site-pkg-python/default.nix
new file mode 100644
index 000000000000..bcba68821eb4
--- /dev/null
+++ b/pkgs/development/interpreters/python/tests/site-pkg-python/default.nix
@@ -0,0 +1,9 @@
+{ buildPythonPackage }:
+
+buildPythonPackage {
+
+  pname = "site_pkg_python";
+  version = "0.0.1";
+
+  src = ./.;
+}
diff --git a/pkgs/development/interpreters/python/tests/site-pkg-python/setup.py b/pkgs/development/interpreters/python/tests/site-pkg-python/setup.py
new file mode 100644
index 000000000000..5325e851162e
--- /dev/null
+++ b/pkgs/development/interpreters/python/tests/site-pkg-python/setup.py
@@ -0,0 +1,6 @@
+from setuptools import setup, find_packages
+setup(
+    name="site_pkg_python",
+    version="0.0.1",
+    packages=find_packages(),
+)
diff --git a/pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/__init__.py b/pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/__init__.py
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/success.py b/pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/success.py
new file mode 100644
index 000000000000..0ca95142bb71
--- /dev/null
+++ b/pkgs/development/interpreters/python/tests/site-pkg-python/site_pkg_python/success.py
@@ -0,0 +1 @@
+True
diff --git a/pkgs/development/interpreters/python/tests/test_python.py b/pkgs/development/interpreters/python/tests/test_python.py
index 0fc4b8a9e91c..a79595dcb1fe 100644
--- a/pkgs/development/interpreters/python/tests/test_python.py
+++ b/pkgs/development/interpreters/python/tests/test_python.py
@@ -50,6 +50,12 @@ class TestCasePython(unittest.TestCase):
     def test_python_version(self):
         self.assertTrue(platform.python_version().startswith(PYTHON_VERSION))
 
+    @unittest.skipIf(IS_NIXENV and IS_VENV, "Unsupported: Import from site-package does not work in nixenv-venv.")
+    @unittest.skipIf(IS_NIXENV and IS_VIRTUALENV, "Unsupported: Import from site-package does not work in nixenv-virtualenv.")
+    @unittest.skipUnless(IS_NIXENV, "Plain python has no site-packages.")
+    def test_site_package_import(self):
+        from site_pkg_python import success
+        self.assertTrue(success)
 
 if __name__ == "__main__":
     unittest.main()
