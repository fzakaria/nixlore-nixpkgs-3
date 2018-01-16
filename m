From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.progressbar2: Get tests running.
Date: Tue, 16 Jan 2018 03:42:57 +0000
Message-ID: <33920.patch.f4508a0adfe8@nixpkgs.nixlore.dev>
In-Reply-To: <33920@nixpkgs.nixlore.dev>
References: <33920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33920/commits/f4508a0adfe87f2a891e9a3188e193ed31b96011
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/progressbar2/default.nix   | 40 ++++++++++++++-----
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
index ab2fa895b22e..214f81ef0de3 100644
--- a/pkgs/development/python-modules/progressbar2/default.nix
+++ b/pkgs/development/python-modules/progressbar2/default.nix
@@ -1,23 +1,45 @@
 { stdenv
+, python
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, isPy3k
 , pytest
 , python-utils
+, sphinx
+, coverage
+, execnet
+, flake8
+, pytestpep8
+, pytestflakes
+, pytestcov
+, pytestcache
+, pep8
 }:
 
-buildPythonPackage (rec {
-  name = "${pname}-${version}";
+buildPythonPackage rec {
   pname = "progressbar2";
   version = "3.12.0";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "16r21cpjvv0spf4mymgpy7hx6977iy11k44n2w9kipwg4lhwh02k";
+  # Use source from GitHub, PyPI is missing tests
+  # https://github.com/WoLpH/python-progressbar/issues/151
+  src = fetchFromGitHub {
+    owner = "WoLpH";
+    repo = "python-progressbar";
+    rev = "v${version}";
+    sha256 = "1gk45sh8cd0kkyvzcvx95z6nlblmyx0x189mjfv3vfa43cr1mb0f";
   };
 
-  buildInputs = [ pytest ];
   propagatedBuildInputs = [ python-utils ];
-  doCheck = false;
+  checkInputs = [
+    pytest sphinx coverage execnet flake8 pytestpep8 pytestflakes pytestcov
+    pytestcache pep8
+  ];
+  # ignore tests on the nix wrapped setup.py and don't flake .eggs directory
+  checkPhase = ''
+    runHook preCheck
+    ${python.interpreter} setup.py test --addopts "--ignore=nix_run_setup.py --ignore=.eggs"
+    runHook postCheck
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://progressbar-2.readthedocs.io/en/latest/;
@@ -25,4 +47,4 @@ buildPythonPackage (rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ ashgillman ];
   };
-})
+}
