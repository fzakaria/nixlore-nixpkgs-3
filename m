From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.PyUtilib: init at 5.6.2
Date: Mon, 19 Mar 2018 12:11:43 +0000
Message-ID: <37372.patch.13b8cab25143@nixpkgs.nixlore.dev>
In-Reply-To: <37372@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372/commits/13b8cab25143658b30061d1ae5ab7a8984e6fbd1
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyutilib/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyutilib/default.nix

diff --git a/pkgs/development/python-modules/pyutilib/default.nix b/pkgs/development/python-modules/pyutilib/default.nix
new file mode 100644
index 000000000000..a2904865fc42
--- /dev/null
+++ b/pkgs/development/python-modules/pyutilib/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, nose
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "PyUtilib";
+  version = "5.6.2";
+
+  propagatedBuildInputs = [ six nose ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "17rynkkq728b7iy65m2rz9gcycipk0r8xiplfb5lvg5l27zm52gv";
+  };
+
+  # Tests requires text files that are not included in the pypi package
+  doCheck = false;
+
+  meta = with lib; {
+    homepage    = https://github.com/PyUtilib/pyutilib;
+    description = "collection of Python utilities";
+    longDescription = ''
+      The PyUtilib project supports a collection of Python utilities, including
+      a well-developed component architecture and extensions to the PyUnit testing
+      framework.
+    '';
+    license     = licenses.bsdOriginal;
+    maintainers = with maintainers; [ ericsagnes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67a088731fe3..5cc961293a7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13009,6 +13009,8 @@ in {
 
   pyspread = callPackage ../development/python-modules/pyspread { };
 
+  pyutilib = callPackage ../development/python-modules/pyutilib { };
+
   pyx = buildPythonPackage rec {
     name = "pyx-${version}";
     version = "0.14.1";
