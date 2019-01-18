From: =?utf-8?b?Q2xhZXMgV2FsbGluICjpn4vlmInoqqAp?= <claes.wallin@greatsinodevelopment.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pythonparser: init at 1.3
Date: Fri, 18 Jan 2019 00:44:45 +0000
Message-ID: <54231.patch.c0070fc0e078@nixpkgs.nixlore.dev>
In-Reply-To: <54231@nixpkgs.nixlore.dev>
References: <54231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54231/commits/c0070fc0e078904cc25bb49a3fba5d0498246210
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pythonparser/default.nix   | 36 +++++++++++++++++++
 .../no_test_parser_teardown.patch             | 14 ++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pythonparser/default.nix
 create mode 100644 pkgs/development/python-modules/pythonparser/no_test_parser_teardown.patch

diff --git a/pkgs/development/python-modules/pythonparser/default.nix b/pkgs/development/python-modules/pythonparser/default.nix
new file mode 100644
index 000000000000..f75c2a55d521
--- /dev/null
+++ b/pkgs/development/python-modules/pythonparser/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python
+, regex
+}:
+
+buildPythonPackage rec {
+  pname = "pythonparser";
+  version = "1.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0qby6w2pcfwxi4w62rly08d9wj32amf6m7rmbrqw0xz6mirq7rrp";
+  };
+
+  # test_parser tearDownModule writes to non-existent directory
+  # It generates a grammar coverage report in ./doc, which exists in git, but
+  # not in the pypi package. We do not make use of the report.
+  # Remove the report call to be able to run tests successfully.
+  patches = [
+    ./no_test_parser_teardown.patch
+  ];
+
+  propagatedBuildInputs = [
+    regex
+  ];
+
+  meta = {
+    description = "A Python parser intended for use in tooling";
+    homepage = https://m-labs.hk/pythonparser;
+    downloadPage = https://github.com/m-labs/pythonparser;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ clacke ];
+  };
+}
diff --git a/pkgs/development/python-modules/pythonparser/no_test_parser_teardown.patch b/pkgs/development/python-modules/pythonparser/no_test_parser_teardown.patch
new file mode 100644
index 000000000000..f7e0234b84ee
--- /dev/null
+++ b/pkgs/development/python-modules/pythonparser/no_test_parser_teardown.patch
@@ -0,0 +1,14 @@
+diff --git a/pythonparser/test/test_parser.py b/pythonparser/test/test_parser.py
+index ff02f0d..b8af242 100644
+--- a/pythonparser/test/test_parser.py
++++ b/pythonparser/test/test_parser.py
+@@ -12,9 +12,6 @@ UnicodeOnly = test_utils.UnicodeOnly
+ if sys.version_info >= (3,):
+     def unicode(x): return x
+ 
+-def tearDownModule():
+-    coverage.report(parser)
+-
+ class ParserTestCase(unittest.TestCase):
+ 
+     maxDiff = None
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bdb5607fe181..22c8fe1dd2c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -714,6 +714,8 @@ in {
 
   python-utils = callPackage ../development/python-modules/python-utils { };
 
+  pythonparser = callPackage ../development/python-modules/pythonparser { };
+
   pytimeparse =  callPackage ../development/python-modules/pytimeparse { };
 
   PyWebDAV = callPackage ../development/python-modules/pywebdav { };
