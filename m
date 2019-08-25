From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.jsonschema3: init at 3.0.2
Date: Sun, 25 Aug 2019 03:19:48 +0000
Message-ID: <67423.patch.890dee6e152a@nixpkgs.nixlore.dev>
In-Reply-To: <67423@nixpkgs.nixlore.dev>
References: <67423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67423/commits/890dee6e152a488dba100bbda776b251e98d16e4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jsonschema3/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonschema3/default.nix

diff --git a/pkgs/development/python-modules/jsonschema3/default.nix b/pkgs/development/python-modules/jsonschema3/default.nix
new file mode 100644
index 000000000000..4d708ea41a11
--- /dev/null
+++ b/pkgs/development/python-modules/jsonschema3/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, buildPythonPackage, fetchPypi, python
+, nose, mock, vcversioner, functools32, setuptools_scm, attrs, pyrsistent, twisted, perf }:
+
+buildPythonPackage rec {
+  pname = "jsonschema";
+  version = "3.0.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "03anb4ljl624lixrsaxfi7i1iwavw39sd8cfkhcy0dr2dixjnjld";
+  };
+
+  nativeBuildInputs = [ setuptools_scm ];
+  checkInputs = [ nose mock vcversioner twisted perf ];
+  propagatedBuildInputs = [ functools32 attrs pyrsistent ];
+
+  postPatch = ''
+    substituteInPlace jsonschema/tests/test_jsonschema_test_suite.py \
+      --replace "python" "${python.pythonForBuild.interpreter}"
+  '';
+
+  checkPhase = ''
+    nosetests
+  '';
+
+  /*
+  ERROR: jsonschema.tests.test_validators.test_Draft7Validator_date_ignores_non_strings
+  ----------------------------------------------------------------------
+  Traceback (most recent call last):
+    File "/nix/store/72gfj2iqmi6pb0b4xsxafmsjj2fnr2hg-python3.7-nose-1.3.7/lib/python3.7/site-packages/nose/case.py", line 197, in runTest
+      self.test(*self.arg)
+  TypeError: test() missing 1 required positional argument: 'self'
+  */
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/Julian/jsonschema;
+    description = "An implementation of JSON Schema validation for Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ domenkozar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c5ff3b32f3a0..ffa583c94af2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3114,6 +3114,8 @@ in {
 
   jsonschema = callPackage ../development/python-modules/jsonschema { };
 
+  jsonschema3 = callPackage ../development/python-modules/jsonschema3 { };
+
   vcversioner = callPackage ../development/python-modules/vcversioner { };
 
   falcon = callPackage ../development/python-modules/falcon { };
