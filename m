From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/39] testtools: 1.9.0 -> 2.3.0
Date: Tue, 12 Dec 2017 15:18:01 +0000
Message-ID: <32602.patch.e997d87d907d@nixpkgs.nixlore.dev>
In-Reply-To: <32602@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602/commits/e997d87d907de0d7f71eebb03e6ad74768d74e69
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix cyclic dependency with fixtures by disabling checkPhase in fixtures
---
 pkgs/development/python-modules/fixtures/default.nix  | 11 +++++++++--
 pkgs/development/python-modules/testtools/default.nix | 11 +++++++----
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/fixtures/default.nix b/pkgs/development/python-modules/fixtures/default.nix
index 62741a787099..bdfca40b0422 100644
--- a/pkgs/development/python-modules/fixtures/default.nix
+++ b/pkgs/development/python-modules/fixtures/default.nix
@@ -17,8 +17,15 @@ buildPythonPackage rec {
     sha256 = "fcf0d60234f1544da717a9738325812de1f42c2fa085e2d9252d8fff5712b2ef";
   };
 
-  propagatedBuildInputs = [ pbr testtools mock ];
+  propagatedBuildInputs = [ pbr mock ];
 
+  # cyclic dependency with testtools, see https://github.com/testing-cabal/fixtures/issues/38
+  postPatch = ''
+    sed -i '/testtools/d' requirements.txt
+  '';
+
+  doCheck = false;
+  checkInputs = [ testtools ];
   checkPhase = ''
     ${python.interpreter} -m testtools.run fixtures.test_suite
   '';
@@ -28,4 +35,4 @@ buildPythonPackage rec {
     homepage = "https://pypi.python.org/pypi/fixtures";
     license = lib.licenses.asl20;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
index e786cb843296..1e2bb789af3a 100644
--- a/pkgs/development/python-modules/testtools/default.nix
+++ b/pkgs/development/python-modules/testtools/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "testtools";
-  version = "1.9.0";
+  version = "2.3.0";
   name = "${pname}-${version}";
 
   # Python 2 only judging from SyntaxError
@@ -24,10 +24,13 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b46eec2ad3da6e83d53f2b0eca9a8debb687b4f71343a074f83a16bbdb3c0644";
+    sha256 = "0n8519lk8aaa91vymz842831181wf7fss98hyllhygi3z1nfq9sq";
   };
 
-  propagatedBuildInputs = [ pbr python_mimeparse extras lxml unittest2 pyrsistent ];
+  propagatedBuildInputs = [
+    pbr python_mimeparse extras lxml unittest2
+    pyrsistent fixtures
+  ];
   buildInputs = [ traceback2 ];
 
   # No tests in archive
@@ -38,4 +41,4 @@ buildPythonPackage rec {
     homepage = https://pypi.python.org/pypi/testtools;
     license = lib.licenses.mit;
   };
-}
\ No newline at end of file
+}
