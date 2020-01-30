From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.subunit: (WIP) actually run tests
Date: Thu, 30 Jan 2020 16:17:28 +0000
Message-ID: <78876.patch.8afa7fc855a2@nixpkgs.nixlore.dev>
In-Reply-To: <78876@nixpkgs.nixlore.dev>
References: <78876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78876/commits/8afa7fc855a2184c6937afa3468866bd64e0ac34
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/subunit/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index 3c159412fd79..03d0b27722ba 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -1,7 +1,11 @@
 { buildPythonPackage
 , pkgs
-, python
 , testtools
+  # Check Inputs
+, fixtures
+, hypothesis
+, pytest
+, python
 , testscenarios
 }:
 
@@ -17,10 +21,14 @@ buildPythonPackage {
     sed -i 's/version=VERSION/version="${pkgs.subunit.version}"/' setup.py
   '';
 
-  checkInputs = [ python testscenarios ];
+  checkInputs = [ fixtures hypothesis pytest python testscenarios ];
   pythonImportsCheck = [ "subunit" ];
   checkPhase = ''
-    ${python.interpreter} all_tests.py
+    # Not very necessary. This test isn't actually currently run
+    substituteInPlace python/iso8601/test_iso8601.py --replace "import iso8601" "import subunit.iso8601 as iso8601"
+
+    ${python.interpreter} -m unittest all_tests.py # theoretically this should run all tests, but doesn't work. /bin/sh can't source paths
+    pytest --pyargs subunit.tests # This has ~30 fails, most down to some classes missing "option" attribute.
   '';
 
   meta = pkgs.subunit.meta;
