From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pythonPackages.symengine: 0.4.0 -> 0.5.0 fix broken package
Date: Sun, 29 Dec 2019 21:46:39 +0000
Message-ID: <76661.patch.2653ddb46c43@nixpkgs.nixlore.dev>
In-Reply-To: <76661@nixpkgs.nixlore.dev>
References: <76661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76661/commits/2653ddb46c43ba3e599f149407ed63357747e9fa
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symengine/default.nix         | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
index 68664d0d0fdb..8a6f032f8cfc 100644
--- a/pkgs/development/python-modules/symengine/default.nix
+++ b/pkgs/development/python-modules/symengine/default.nix
@@ -11,13 +11,13 @@
 
 buildPythonPackage rec {
   pname = "symengine";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "symengine";
     repo = "symengine.py";
     rev = "v${version}";
-    sha256 = "07i9rwxphi4zgwc7y6f6qvq73iym2cx4k1bpd7rmd3wkpgrrfxqx";
+    sha256 = "0nk553za7f9dp5fb0lsqj30y5cpmzlwzrhwrn0bcd99nd0r0hwvd";
   };
 
   postConfigure = ''
@@ -28,12 +28,17 @@ buildPythonPackage rec {
       --replace "SET(CYTHON_BIN cython" "SET(CYTHON_BIN ${cython}/bin/cython"
   '';
 
-  buildInputs = [ cython cmake ];
+  nativeBuildInputs = [
+    cython
+  ];
 
-  checkInputs = [ pytest sympy ];
+  checkInputs = [
+    pytest
+    sympy
+  ];
 
   setupPyBuildFlags = [
-    "--symengine-dir=${symengine}/"
+    "--symengine-dir=${symengine}"
     "--define=\"CYTHON_BIN=${cython}/bin/cython\""
   ];
 
@@ -48,6 +53,5 @@ buildPythonPackage rec {
     homepage = https://github.com/symengine/symengine.py;
     license = licenses.mit;
     maintainers = [ maintainers.costrouc ];
-    broken = true;
   };
 }
