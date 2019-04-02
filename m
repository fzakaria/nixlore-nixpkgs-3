From: =?utf-8?q?Jakub_Fi=C5=A1er?= <jakub@ufiseru.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add pyghmi - required by Ansible IPMI module
Date: Tue, 02 Apr 2019 12:04:16 +0000
Message-ID: <58780.patch.54d7fe6f1b31@nixpkgs.nixlore.dev>
In-Reply-To: <58780@nixpkgs.nixlore.dev>
References: <58780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58780/commits/54d7fe6f1b31fc557412a5cbc7b732f31548167b
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hacking/default.nix        | 35 ++++++++++++++++++
 .../python-modules/mox3/default.nix           |  7 ++--
 .../openstackdocstheme/default.nix            | 28 +++++++++++++++
 .../python-modules/oslotest/default.nix       | 36 +++++++++++++++++++
 .../python-modules/pyghmi/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++++
 6 files changed, 145 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/python-modules/hacking/default.nix
 create mode 100644 pkgs/development/python-modules/openstackdocstheme/default.nix
 create mode 100644 pkgs/development/python-modules/oslotest/default.nix
 create mode 100644 pkgs/development/python-modules/pyghmi/default.nix

diff --git a/pkgs/development/python-modules/hacking/default.nix b/pkgs/development/python-modules/hacking/default.nix
new file mode 100644
index 000000000000..661662e4d268
--- /dev/null
+++ b/pkgs/development/python-modules/hacking/default.nix
@@ -0,0 +1,35 @@
+{ lib 
+, stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, flake8
+, pbr
+, reno
+, six
+}:
+
+buildPythonPackage rec{
+  pname = "hacking";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "23a306f3a1070a4469a603886ba709780f02ae7e0f1fc7061e5c6fb203828fee";
+  };
+
+  buildInputs = [ flake8 pbr reno six ];
+
+  patchPhase = ''
+    sed -i 's@flake8<2.7.0,>=2.6.0@flake8>=2.6.0@' requirements.txt
+    sed -i 's@python@${python.interpreter}@' .testr.conf
+  '';
+
+  meta = with lib; {
+    homepage = https://github.com/openstack-dev/hacking;
+    description = "OpenStack Hacking Style Checks";
+    license = licenses.apache;
+    maintainers = with maintainers; [ cptMikky ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/mox3/default.nix b/pkgs/development/python-modules/mox3/default.nix
index be6a4c7c8a5d..8a34de64afef 100644
--- a/pkgs/development/python-modules/mox3/default.nix
+++ b/pkgs/development/python-modules/mox3/default.nix
@@ -13,16 +13,13 @@
 
 buildPythonPackage rec {
   pname = "mox3";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b13c0b8459d6fb0688f9a4e70feeec43fa2cca05b727fc01156789596e083bb1";
+    sha256 = "210ccaf5829de3e133f0fb8ab798cdb82663aae09b715130fc4765f18234162a";
   };
 
-  patchPhase = ''
-    sed -i 's@python@${python.interpreter}@' .testr.conf
-  '';
 
   buildInputs = [ subunit testrepository testtools six ];
   propagatedBuildInputs = [ pbr fixtures ];
diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
new file mode 100644
index 000000000000..9d378e63bf9c
--- /dev/null
+++ b/pkgs/development/python-modules/openstackdocstheme/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, dulwich
+, pbr
+, sphinx
+}:
+
+buildPythonPackage rec{
+  pname = "openstackdocstheme";
+  version = "1.29.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "d01b8b9af1789259fcc147d148e95ac00d94b3d829439ac6dd1dc9ec10651f5c";
+  };
+
+  buildInputs = [ dulwich pbr sphinx ];
+
+  meta = with lib; {
+    homepage = https://github.com/openstack/openstackdocstheme;
+    description = "Sphinx theme for RST-sourced documentation published to docs.openstack.org";
+    license = licenses.apache;
+    maintainers = with maintainers; [ cptMikky ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/oslotest/default.nix b/pkgs/development/python-modules/oslotest/default.nix
new file mode 100644
index 000000000000..f570aa73333c
--- /dev/null
+++ b/pkgs/development/python-modules/oslotest/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, fixtures
+, mox3
+, subunit
+}:
+
+buildPythonPackage rec{
+  pname = "oslotest";
+  version = "3.7.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "c29ff0199be630653ce4fe83748dd8a58659fa4524e877e3213320645178cb97";
+  };
+
+  buildInputs = [ fixtures mox3 subunit ];
+
+  #checkInputs = [ nose ];
+
+#  checkPhase = ''
+#    # https://github.com/pytoolz/toolz/issues/357
+#    rm toolz/tests/test_serialization.py
+#    nosetests toolz/tests
+#  '';
+
+  meta = with lib; {
+    homepage = https://github.com/openstack/oslotest/;
+    description = "OpenStack Testing Framework and Utilities`";
+    license = licenses.apache;
+    maintainers = with maintainers; [ cptMikky ];
+  };
+}
+
diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
new file mode 100644
index 000000000000..c445dd8924cf
--- /dev/null
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchPypi
+, cryptography
+, oslotest
+, pbr
+}:
+
+buildPythonPackage rec{
+  pname = "pyghmi";
+  version = "1.2.16";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "2b474e04f526035d2fc0e2f0b22246316ea34af1dca8269201bbd202812d7a99";
+  };
+
+  buildInputs = [ pbr oslotest cryptography ];
+
+  #checkInputs = [ nose ];
+
+#  checkPhase = ''
+#    # https://github.com/pytoolz/toolz/issues/357
+#    rm toolz/tests/test_serialization.py
+#    nosetests toolz/tests
+#  '';
+
+  meta = with lib; {
+    homepage = https://github.com/openstack/pyghmi;
+    description = "A Pure python IPMI library";
+    license = licenses.apache;
+    maintainers = with maintainers; [ cptMikky ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aad6a3976f40..a1601ed658ac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -450,6 +450,8 @@ in {
 
   habanero = callPackage ../development/python-modules/habanero { };
 
+  hacking = callPackage ../development/python-modules/hacking { };
+
   helper = callPackage ../development/python-modules/helper { };
 
   histbook = callPackage ../development/python-modules/histbook { };
@@ -553,8 +555,12 @@ in {
 
   oauthenticator = callPackage ../development/python-modules/oauthenticator { };
 
+  openstackdocstheme = callPackage ../development/python-modules/openstackdocstheme { };
+
   ordered-set = callPackage ../development/python-modules/ordered-set { };
 
+  oslotest = callPackage ../development/python-modules/oslotest { };
+
   osmnx = callPackage ../development/python-modules/osmnx { };
 
   outcome = callPackage ../development/python-modules/outcome {};
@@ -657,6 +663,8 @@ in {
 
   pygdbmi = callPackage ../development/python-modules/pygdbmi { };
 
+  pyghmi = callPackage ../development/python-modules/pyghmi { };
+
   pygmo = callPackage ../development/python-modules/pygmo { };
 
   pygobject2 = callPackage ../development/python-modules/pygobject {
