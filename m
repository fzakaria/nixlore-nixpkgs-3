From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/37] pythonPackages.subunit: 1.0.0 -> 1.3.0
Date: Tue, 11 Sep 2018 17:07:41 +0000
Message-ID: <46531.patch.e1733a2b8e3a@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/e1733a2b8e3ab54466dce8ee6f2031529f88ca1a
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - move to python-modules
 - test cannot all pass not packaged
---
 .../python-modules/subunit/default.nix        | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 15 +-------
 2 files changed, 37 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/development/python-modules/subunit/default.nix

diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
new file mode 100644
index 000000000000..70ede3bb4353
--- /dev/null
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -0,0 +1,36 @@
+{ stdenv
+, pkgs
+, buildPythonPackage
+, fetchPypi
+, python
+, testtools
+, testscenarios
+, hypothesis
+, fixtures
+}:
+
+buildPythonPackage rec {
+  pname = "python-subunit";
+  version = "1.3.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9607edbee4c1e5a30ff88549ce8d9feb0b9bcbcb5e55033a9d76e86075465cbb";
+  };
+
+  checkInputs = [ testscenarios hypothesis fixtures ];
+  propagatedBuildInputs = [ testtools ];
+
+  checkPhase = ''
+    ${python.interpreter} -m testtools.run subunit.tests.test_suite
+  '';
+
+  # requires full repository for tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = http://launchpad.net/subunit;
+    description = "Python implementation of subunit test streaming protocol";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a45d90b3e21f..c58c2d589ea6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12935,20 +12935,7 @@ in {
     };
   };
 
-  subunit = buildPythonPackage rec {
-    name = pkgs.subunit.name;
-    src = pkgs.subunit.src;
-
-    propagatedBuildInputs = with self; [ testtools testscenarios ];
-    nativeBuildInputs = [ pkgs.pkgconfig ];
-    buildInputs = [ pkgs.check pkgs.cppunit ];
-
-    patchPhase = ''
-      sed -i 's/version=VERSION/version="${pkgs.subunit.version}"/' setup.py
-    '';
-
-    meta = pkgs.subunit.meta;
-  };
+  subunit = callPackage ../development/python-modules/subunit { };
 
   sure = buildPythonPackage rec {
     name = "sure-${version}";
