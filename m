From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/37] pythonPackages.mox3: 0.23.0 -> 0.26.0
Date: Tue, 11 Sep 2018 17:07:34 +0000
Message-ID: <46531.patch.b55113fd826e@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/b55113fd826e6688b0fb97d66226b25d87155cf2
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - move to python-modules
 - all but 3 test pass in python3.6 skip.
 - aded meta
---
 .../python-modules/mox3/default.nix           | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 21 +--------
 2 files changed, 47 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/python-modules/mox3/default.nix

diff --git a/pkgs/development/python-modules/mox3/default.nix b/pkgs/development/python-modules/mox3/default.nix
new file mode 100644
index 000000000000..d4328570d2ea
--- /dev/null
+++ b/pkgs/development/python-modules/mox3/default.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, pbr
+, fixtures
+, subunit
+, testrepository
+, testtools
+, six
+, openstackdocstheme
+, sphinx
+, stestr
+, coverage
+, flake8
+, isPy36
+}:
+
+buildPythonPackage rec {
+  pname = "mox3";
+  version = "0.26.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "b13c0b8459d6fb0688f9a4e70feeec43fa2cca05b727fc01156789596e083bb1";
+  };
+
+  # Relax version contraint
+  patchPhase = ''
+    sed -i 's/flake8<2.6.0,>=2.5.4/flake8>=2.5.4/' test-requirements.txt
+  '';
+
+  # All but 3 tests pass in pyhon3.6
+  #  FAIL: mox3.tests.test_mox.RegexTest.testReprWithFlags
+  #  ValueError: cannot use LOCALE flag with a str pattern
+  doCheck = !isPy36;
+
+  checkInputs = [ subunit testrepository testtools six openstackdocstheme sphinx stestr coverage flake8 ];
+  propagatedBuildInputs = [ pbr fixtures ];
+
+  meta = with stdenv.lib; {
+    homepage = https://docs.openstack.org/mox3/latest/;
+    description = "Mock object framework for Python";
+    license = licenses.asl20;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bd328edbaab..7bd877d294f2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8818,26 +8818,7 @@ in {
 
   mecab-python3 = callPackage ../development/python-modules/mecab-python3 { };
 
-  mox3 = buildPythonPackage rec {
-    name = "mox3-${version}";
-    version = "0.23.0";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/m/mox3/${name}.tar.gz";
-      sha256 = "0q26sg0jasday52a7y0cch13l0ssjvr4yqnvswqxsinj1lv5ld88";
-    };
-
-    patchPhase = ''
-      sed -i 's@python@${python.interpreter}@' .testr.conf
-    '';
-
-    #  FAIL: mox3.tests.test_mox.RegexTest.testReprWithFlags
-    #  ValueError: cannot use LOCALE flag with a str pattern
-    doCheck = !isPy36;
-
-    buildInputs = with self; [ subunit testrepository testtools six ];
-    propagatedBuildInputs = with self; [ pbr fixtures ];
-  };
+  mox3 = callPackage ../development/python-modules/mox3 { };
 
   doc8 = callPackage ../development/python-modules/doc8 { };
 
