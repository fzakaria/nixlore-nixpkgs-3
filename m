From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pandas: 0.23.4 -> 0.24.1
Date: Wed, 20 Feb 2019 14:31:33 +0000
Message-ID: <56092.patch.ac537331630b@nixpkgs.nixlore.dev>
In-Reply-To: <56092@nixpkgs.nixlore.dev>
References: <56092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56092/commits/ac537331630b9b1db9bc139e9da04ebbdc62e81f
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 0fa5db6ca101..14fd1b53e628 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -3,6 +3,7 @@
 , python
 , stdenv
 , pytest
+, hypothesis
 , glibcLocales
 , cython
 , dateutil
@@ -28,14 +29,14 @@ let
 
 in buildPythonPackage rec {
   pname = "pandas";
-  version = "0.23.4";
+  version = "0.24.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "5b24ca47acf69222e82530e89111dd9d14f9b970ab2cd3a1c2c78f0c4fbba4f4";
+    sha256 = "1bvixhfc65mqpp2gnnlby86dqh09f6yi8dp8wz7bpsh14p5j2n23";
   };
 
-  checkInputs = [ pytest glibcLocales moto ];
+  checkInputs = [ pytest glibcLocales moto hypothesis ];
 
   buildInputs = [ cython ] ++ optional isDarwin libcxx;
   propagatedBuildInputs = [
