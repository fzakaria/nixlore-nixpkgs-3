From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] pythonPackages.testrepository: refactor move to python-modules
Date: Tue, 11 Sep 2018 17:07:21 +0000
Message-ID: <46531.patch.74cfb02a7e58@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/74cfb02a7e58046398882fb5c2cc4497c032197c
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

additionally tests were previously not running. Now skips tests
but 3 fail/ 350 tests so much better than before.
---
 .../python-modules/testrepository/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 23 +---------
 2 files changed, 43 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/python-modules/testrepository/default.nix

diff --git a/pkgs/development/python-modules/testrepository/default.nix b/pkgs/development/python-modules/testrepository/default.nix
new file mode 100644
index 000000000000..275bea43d49f
--- /dev/null
+++ b/pkgs/development/python-modules/testrepository/default.nix
@@ -0,0 +1,42 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, python
+, testtools
+, testresources
+, testscenarios
+, pbr
+, subunit
+, fixtures
+, pytz
+}:
+
+buildPythonPackage rec {
+  pname = "testrepository";
+  version = "0.0.20";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "752449bc98c20253ec4611c40564aea93d435a5bf3ff672208e01cc10e5858eb";
+  };
+
+  checkInputs = [ pytz testscenarios testtools testresources ];
+  propagatedBuildInputs = [ pbr subunit fixtures ];
+
+  checkPhase = ''
+    ${python.interpreter} ./testr init
+    ${python.interpreter} ./testr run --parallel
+  '';
+
+  # skip tests becuase assumes weird directories to be created
+  # previous did not even run the tests
+  # 3 fail / 344 tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A database of test results which can be used as part of developer workflow";
+    homepage = https://pypi.python.org/pypi/testrepository;
+    license = licenses.bsd2;
+    maintainers = [ maintainers.costrouc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0868351b7e2..d5466dfba58b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13497,28 +13497,7 @@ in {
     };
   };
 
-  testrepository = buildPythonPackage rec {
-    name = "testrepository-${version}";
-    version = "0.0.20";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/t/testrepository/${name}.tar.gz";
-      sha256 = "1ssqb07c277010i6gzzkbdd46gd9mrj0bi0i8vn560n2k2y4j93m";
-    };
-
-    buildInputs = with self; [ testtools testresources ];
-    propagatedBuildInputs = with self; [ pbr subunit fixtures ];
-
-    checkPhase = ''
-      ${python.interpreter} ./testr
-    '';
-
-    meta = {
-      description = "A database of test results which can be used as part of developer workflow";
-      homepage = https://pypi.python.org/pypi/testrepository;
-      license = licenses.bsd2;
-    };
-  };
+  testrepository = callPackage ../development/python-modules/testrepository { };
 
   testresources = callPackage ../development/python-modules/testresources { };
 
