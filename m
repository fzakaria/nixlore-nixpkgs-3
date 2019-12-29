From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.spare: refactor fix broken build full tests
Date: Sun, 29 Dec 2019 21:46:38 +0000
Message-ID: <76661.patch.70b589924c58@nixpkgs.nixlore.dev>
In-Reply-To: <76661@nixpkgs.nixlore.dev>
References: <76661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76661/commits/70b589924c58026d0c3f461c8173bcbe7e24502e
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sparse/default.nix         | 24 ++++++++++++-------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/sparse/default.nix b/pkgs/development/python-modules/sparse/default.nix
index ec126e963b01..1a7d0b658cf9 100644
--- a/pkgs/development/python-modules/sparse/default.nix
+++ b/pkgs/development/python-modules/sparse/default.nix
@@ -1,25 +1,34 @@
 { lib
 , buildPythonPackage
-, fetchPypi
-, isPy3k
+, fetchFromGitHub
 , numpy
 , scipy
 , numba
 , pytest
+, pytestcov
+, pytest-flake8
+, isPy27
 }:
 
 buildPythonPackage rec {
   pname = "sparse";
   version = "0.8.0";
 
-  disabled = !isPy3k;
+  disabled = isPy27;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a3dc14ee5314caa2e64331b0b50c8f92e8999d7d275179a804a114e6cb1f8b81";
+  src = fetchFromGitHub {
+    owner = "pydata";
+    repo = pname;
+    rev = version;
+    sha256 = "0mhzmzi8z1f0clvrpm7adx3q414jp329ixczks0wkxamsg8plx5y";
   };
 
-  checkInputs = [ pytest ];
+  checkInputs = [
+    pytest
+    pytestcov
+    pytest-flake8
+  ];
+
   propagatedBuildInputs = [
     numpy
     scipy
@@ -35,6 +44,5 @@ buildPythonPackage rec {
     homepage = https://github.com/pydata/sparse/;
     license = licenses.bsd3;
     maintainers = [ maintainers.costrouc ];
-    broken = true;
   };
 }
