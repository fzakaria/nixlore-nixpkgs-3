From: "Maik Figura" <maik@maikfigura.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Move pluggy to separate module
Date: Wed, 06 Dec 2017 20:24:15 +0000
Message-ID: <32392.patch.bf53189d270c@nixpkgs.nixlore.dev>
In-Reply-To: <32392@nixpkgs.nixlore.dev>
References: <32392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32392/commits/bf53189d270c9f3401660eff92fca3108531f03d
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit moves pluggy (which was long forgotten) to a separate
module. Pytest introduces pluggy as a dependency. To be able to
react easier to that and to keep it updated more frequently via
`update-python-libraries.sh` it is moved to a separate module.
---
 .../python-modules/pluggy/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 23 +++++-------------
 2 files changed, 30 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/pluggy/default.nix

diff --git a/pkgs/development/python-modules/pluggy/default.nix b/pkgs/development/python-modules/pluggy/default.nix
new file mode 100644
index 000000000000..91300aecb883
--- /dev/null
+++ b/pkgs/development/python-modules/pluggy/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest, six, doCheck ? true }:
+buildPythonPackage rec {
+  pname = "pluggy";
+  version = "0.6.0";
+  name = "${pname}-${version}";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "7f8ae7f5bdf75671a718d2daf0a64b7885f74510bcd98b1a0bb420eb9a9d0cff";
+  };
+
+  checkInputs = stdenv.lib.optionals doCheck [ pytest ];
+
+  checkPhase = ''
+    pytest testing/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A minimalist production ready plugin system";
+    homepage = "https://pluggy.readthedocs.io/en/latest/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jgeerds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7059f1749c2c..cccb24cb3d0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -230,6 +230,8 @@ in {
 
   intelhex = callPackage ../development/python-modules/intelhex { };
 
+  lmtpd = callPackage ../development/python-modules/lmtpd { };
+
   mpi4py = callPackage ../development/python-modules/mpi4py {
     mpi = pkgs.openmpi;
   };
@@ -344,6 +346,8 @@ in {
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
 
+  salmon = callPackage ../development/python-modules/salmon { };
+
   simpleeval = callPackage ../development/python-modules/simpleeval { };
 
   sip = callPackage ../development/python-modules/sip { };
@@ -3590,6 +3594,8 @@ in {
     };
   };
 
+  pluggy = callPackage ../development/python-modules/pluggy { };
+
   pytest = self.pytest_32;
 
   pytest_27 = callPackage ../development/python-modules/pytest/2_7.nix {};
@@ -23087,23 +23093,6 @@ EOF
     };
   };
 
-  pluggy = buildPythonPackage rec {
-    name = "pluggy-${version}";
-    version = "0.3.1";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pluggy/${name}.tar.gz";
-      sha256 = "18qfzfm40bgx672lkg8q9x5hdh76n7vax99aank7vh2nw21wg70m";
-    };
-
-    meta = {
-      description = "Plugin and hook calling mechanisms for Python";
-      homepage = "https://pypi.python.org/pypi/pluggy";
-      license = licenses.mit;
-      maintainers = with maintainers; [ jgeerds ];
-    };
-  };
-
   xcffib = buildPythonPackage rec {
     version = "0.3.2";
     name = "xcffib-${version}";
