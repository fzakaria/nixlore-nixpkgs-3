From: "Tobias Happ" <tobias.happ@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.pylint-django: init at 2.0.9
Date: Sun, 23 Jun 2019 15:42:51 +0000
Message-ID: <63692.patch.ebc7951c27c7@nixpkgs.nixlore.dev>
In-Reply-To: <63692@nixpkgs.nixlore.dev>
References: <63692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63692/commits/ebc7951c27c797cd912061fa7e557766e8e5e9d4
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylint-django/default.nix  | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylint-django/default.nix

diff --git a/pkgs/development/python-modules/pylint-django/default.nix b/pkgs/development/python-modules/pylint-django/default.nix
new file mode 100644
index 000000000000..a098b041adcc
--- /dev/null
+++ b/pkgs/development/python-modules/pylint-django/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, fetchPypi, pylint-plugin-utils, pylint
+, django-tables2, factory_boy, pytest, python, isPy27 }:
+
+buildPythonPackage rec {
+  pname = "pylint-django";
+  version = "2.0.9";
+
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1xbnmsh3d820am2blrpc5cl371il66182z80dni9gp7vpxi2amn0";
+  };
+
+  propagatedBuildInputs = [ pylint-plugin-utils pylint ];
+  checkInputs = [ django-tables2 factory_boy pytest ];
+
+  checkPhase = "${python.interpreter} pylint_django/tests/test_func.py";
+
+  meta = with stdenv.lib; {
+    description = "Pylint plugin for improving code analysis for when using Django";
+    homepage = https://github.com/PyCQA/pylint-django;
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ gerschtli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8e23f621e7b..37bff28c18f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4415,6 +4415,8 @@ in {
   pylint = if isPy3k then callPackage ../development/python-modules/pylint { }
            else callPackage ../development/python-modules/pylint/1.9.nix { };
 
+  pylint-django = callPackage ../development/python-modules/pylint-django { };
+
   pylint-plugin-utils = callPackage ../development/python-modules/pylint-plugin-utils { };
 
   pyomo = callPackage ../development/python-modules/pyomo { };
