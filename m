From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/37] pythonPackages.cliff: init at 2.13.0
Date: Tue, 11 Sep 2018 17:07:53 +0000
Message-ID: <46531.patch.6add11f7a861@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/6add11f7a86127dd3d43e9c589ef90d049032ed6
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - all tests pass
 - fetchPypi
 - full meta
---
 .../python-modules/cliff/default.nix          | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/cliff/default.nix

diff --git a/pkgs/development/python-modules/cliff/default.nix b/pkgs/development/python-modules/cliff/default.nix
new file mode 100644
index 000000000000..f8a49fceda91
--- /dev/null
+++ b/pkgs/development/python-modules/cliff/default.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pbr
+, cmd2
+, attrs
+, prettytable
+, pyparsing
+, six
+, stevedore
+, unicodecsv
+, pyyaml
+, subunit
+, testrepository
+, testtools
+, mock
+, testscenarios
+, coverage
+, sphinx
+, pkgs
+}:
+
+buildPythonPackage rec {
+  version = "2.13.0";
+  pname = "cliff";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "447f0afe5fab907c51e3e451e6915cba424fe4a98962a5bdd7d4420b9d6aed35";
+  };
+
+  checkInputs = [ subunit testrepository testtools mock testscenarios coverage sphinx pkgs.which ];
+  propagatedBuildInputs = [ pbr cmd2 attrs prettytable pyparsing six stevedore unicodecsv pyyaml ];
+
+  meta = with stdenv.lib; {
+    homepage = https://docs.openstack.org/cliff/latest/;
+    description = "Command Line Interface Formulation Framework";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 43203cfedd2c..b91d05ea1198 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -240,6 +240,8 @@ in {
 
   cdecimal = callPackage ../development/python-modules/cdecimal { };
 
+  cliff = callPackage ../development/python-modules/cliff { };
+
   clustershell = callPackage ../development/python-modules/clustershell { };
 
   cozy = callPackage ../development/python-modules/cozy { };
