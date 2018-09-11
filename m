From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/37] pythonPackages.testscenarios: 0.4 -> 0.5.0
Date: Tue, 11 Sep 2018 17:07:37 +0000
Message-ID: <46531.patch.5ecaf0c9ffba@nixpkgs.nixlore.dev>
In-Reply-To: <46531@nixpkgs.nixlore.dev>
References: <46531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46531/commits/5ecaf0c9ffba41c422a491a5c3f66dfb3ef53bff
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - move to python-modules
 - fetchPypi
 - added testing all pass
---
 .../python-modules/testscenarios/default.nix  | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 18 +----------
 2 files changed, 31 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/testscenarios/default.nix

diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix
new file mode 100644
index 000000000000..406c43ef135e
--- /dev/null
+++ b/pkgs/development/python-modules/testscenarios/default.nix
@@ -0,0 +1,30 @@
+{ stdenv
+, buildPythonPackage
+, python
+, fetchPypi
+, pbr
+, testtools
+}:
+
+buildPythonPackage rec {
+ pname = "testscenarios";
+ version = "0.5.0";
+
+ src = fetchPypi {
+   inherit pname version;
+   sha256 = "c257cb6b90ea7e6f8fef3158121d430543412c9a87df30b5dde6ec8b9b57a2b6";
+ };
+
+ propagatedBuildInputs = [ testtools pbr ];
+
+ checkPhase = ''
+   ${python.interpreter} -m testtools.run testscenarios.test_suite
+ '';
+
+ meta = with stdenv.lib; {
+   description = "A pyunit extension for dependency injection";
+   homepage = https://pypi.python.org/pypi/testscenarios;
+   license = licenses.asl20;
+   maintainers = [ maintainers.costrouc ];
+ };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0030eb1d18d4..b357d9479239 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13167,23 +13167,7 @@ in {
     };
   };
 
-  testscenarios = buildPythonPackage rec {
-    name = "testscenarios-${version}";
-    version = "0.4";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/t/testscenarios/${name}.tar.gz";
-      sha256 = "1671jvrvqlmbnc42j7pc5y6vc37q44aiwrq0zic652pxyy2fxvjg";
-    };
-
-    propagatedBuildInputs = with self; [ testtools ];
-
-    meta = {
-      description = "A pyunit extension for dependency injection";
-      homepage = https://pypi.python.org/pypi/testscenarios;
-      license = licenses.asl20;
-    };
-  };
+  testscenarios = callPackage ../development/python-modules/testscenarios { };
 
   testpath = buildPythonPackage rec {
     pname = "testpath";
