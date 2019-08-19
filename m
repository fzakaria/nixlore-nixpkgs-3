From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.jenkinsapi: fixing tests
Date: Mon, 19 Aug 2019 15:28:34 +0000
Message-ID: <66937.patch.b33e3ba863dd@nixpkgs.nixlore.dev>
In-Reply-To: <66937@nixpkgs.nixlore.dev>
References: <66937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66937/commits/b33e3ba863ddbb725a97ead69fceb6ece8022b0a
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jenkinsapi/default.nix     | 31 ++++++++++++++++++-
 1 file changed, 30 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jenkinsapi/default.nix b/pkgs/development/python-modules/jenkinsapi/default.nix
index edfeb0a59714..0e8684b65abf 100644
--- a/pkgs/development/python-modules/jenkinsapi/default.nix
+++ b/pkgs/development/python-modules/jenkinsapi/default.nix
@@ -7,6 +7,14 @@
 , mock
 , nose
 , unittest2
+, requests-kerberos
+, codecov
+, tox
+, pylint
+, pycodestyle
+, pytest
+, pytestcov
+, pytest-mock
 }:
 
 buildPythonPackage rec {
@@ -18,8 +26,29 @@ buildPythonPackage rec {
     sha256 = "bf35b208fe05e65508f3b8bbb0f91d164b007632e27ebe5f54041174b681b696";
   };
 
+  patchPhase = ''
+    # Removing unpure tests
+    rm -fr jenkinsapi_tests/systests/conftest.py jenkinsapi_tests/unittests
+    substituteInPlace test-requirements.txt \
+      --replace "pytest==3.7.0" "pytest"
+  '';
+
+
   propagatedBuildInputs = [ pytz requests ];
-  buildInputs = [ coverage mock nose unittest2 ];
+  checkInputs = [
+    requests-kerberos
+    codecov
+    tox
+    pylint
+    pycodestyle
+    coverage
+    mock
+    nose
+    unittest2
+    pytest
+    pytestcov
+    pytest-mock
+  ];
 
   meta = with stdenv.lib; {
     description = "A Python API for accessing resources on a Jenkins continuous-integration server";
