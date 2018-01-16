From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.nimfa: Follow conventions.
Date: Tue, 16 Jan 2018 03:41:07 +0000
Message-ID: <33918.patch.b6d615ff7e86@nixpkgs.nixlore.dev>
In-Reply-To: <33918@nixpkgs.nixlore.dev>
References: <33918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33918/commits/b6d615ff7e8664bd5900517a95ad4639c7cf99c1
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nimfa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nimfa/default.nix b/pkgs/development/python-modules/nimfa/default.nix
index 87f7755fcf2b..cfe7180fac22 100644
--- a/pkgs/development/python-modules/nimfa/default.nix
+++ b/pkgs/development/python-modules/nimfa/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , buildPythonPackage
 , fetchPypi
+, isPy3k
 , numpy
 , scipy
 , matplotlib
@@ -8,7 +9,6 @@
 }:
 
 buildPythonPackage rec {
-  name = "${pname}-${version}";
   pname = "nimfa";
   version = "1.3.1";
 
@@ -18,8 +18,8 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [ numpy scipy ];
-  buildInputs = [ matplotlib pytest ];
-  doCheck = false; # errors
+  checkInputs = [ matplotlib pytest ];
+  doCheck = !isPy3k;  # https://github.com/marinkaz/nimfa/issues/42
 
   meta = with stdenv.lib; {
     description = "Nonnegative matrix factorization library";
