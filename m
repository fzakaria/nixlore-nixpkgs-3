From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.Pyomo: init at 5.4.3
Date: Mon, 19 Mar 2018 12:11:44 +0000
Message-ID: <37372.patch.f663b1b09db5@nixpkgs.nixlore.dev>
In-Reply-To: <37372@nixpkgs.nixlore.dev>
References: <37372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37372/commits/f663b1b09db5435ac1b8544e2d4350bbfe4881e9
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyomo/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyomo/default.nix

diff --git a/pkgs/development/python-modules/pyomo/default.nix b/pkgs/development/python-modules/pyomo/default.nix
new file mode 100644
index 000000000000..a96d3f3583a4
--- /dev/null
+++ b/pkgs/development/python-modules/pyomo/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyutilib
+, ply
+, appdirs
+}:
+
+buildPythonPackage rec {
+  pname = "Pyomo";
+  version = "5.4.3";
+
+  propagatedBuildInputs = [ pyutilib ply appdirs ];
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "08hgpf8fs8n8zlpmv3zlcgdw6306ymq1m9ma92v3x5nqnkhqfa3j";
+  };
+
+  # Tests try to install packages
+  doCheck = false;
+
+  meta = with lib; {
+    homepage    = http://www.pyomo.org/;
+    description = "Collection of software packages for formulating optimization models";
+    longDescription = ''
+      Pyomo is a Python-based, open-source optimization modeling language
+      with a diverse set of optimization capabilities.
+    '';
+    license     = lib.licenses.bsd3;
+    maintainers = with maintainers; [ ericsagnes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cc961293a7d..8135bc224d26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12993,6 +12993,8 @@ in {
 
   pylint = callPackage ../development/python-modules/pylint { };
 
+  pyomo = callPackage ../development/python-modules/pyomo { };
+
   pyopencl = callPackage ../development/python-modules/pyopencl { };
 
   pyproj = callPackage ../development/python-modules/pyproj {
