From: "Chris Ostrouchov" <chris.ostrouchov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pythonPackages.sympy: refactor use github and enable tests
Date: Wed, 24 Jul 2019 17:55:10 +0000
Message-ID: <65344.patch.4ffccd92818c@nixpkgs.nixlore.dev>
In-Reply-To: <65344@nixpkgs.nixlore.dev>
References: <65344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65344/commits/4ffccd92818c19979f366cf5be1f1303fdf4054b
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sympy/default.nix          | 25 ++++++++-----------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
index c09267662c17..11cf6345e9cf 100644
--- a/pkgs/development/python-modules/sympy/default.nix
+++ b/pkgs/development/python-modules/sympy/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , fetchpatch
 , glibcLocales
 , mpmath
@@ -10,17 +10,16 @@ buildPythonPackage rec {
   pname = "sympy";
   version = "1.4"; # Upgrades may break sage. Please test or ping @timokau.
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1q937csy8rd18pk2fz1ssj7jyj7l3rjx4nzbiz5vcymfhrb1x8bi";
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "sympy-${version}";
+    sha256 = "0rpp82alvli7w3cab7h4dyydkk00nkc6nf3ph35kjywxpdnp3fsm";
   };
 
-  checkInputs = [ glibcLocales ];
-
-  propagatedBuildInputs = [ mpmath ];
-
-  # tests take ~1h
-  doCheck = false;
+  propagatedBuildInputs = [
+    mpmath
+  ];
 
   patches = [
     # to be fixed by https://github.com/sympy/sympy/pull/13476
@@ -30,14 +29,10 @@ buildPythonPackage rec {
     })
   ];
 
-  preCheck = ''
-    export LANG="en_US.UTF-8"
-  '';
-
   meta = {
     description = "A Python library for symbolic mathematics";
     homepage    = http://www.sympy.org/;
     license     = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lovek323 timokau ];
+    maintainers = with lib.maintainers; [ lovek323 timokau costrouc ];
   };
 }
