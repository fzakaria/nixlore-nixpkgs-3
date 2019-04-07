From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pybcrypt: remove old and insecure package
Date: Sun, 07 Apr 2019 22:34:39 +0000
Message-ID: <59137.patch.a345852ca5db@nixpkgs.nixlore.dev>
In-Reply-To: <59137@nixpkgs.nixlore.dev>
References: <59137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59137/commits/a345852ca5dbb9cee00e2a948882146a7ff5b8d9
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pybcrypt has had open vulnerabilities for years
and is unlikely to ever be updated;
there are no users in nixpkgs.
Other alternatives such as the `bcrypt` python module are available.
---
 .../python-modules/pybcrypt/default.nix       | 21 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 23 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pybcrypt/default.nix

diff --git a/pkgs/development/python-modules/pybcrypt/default.nix b/pkgs/development/python-modules/pybcrypt/default.nix
deleted file mode 100644
index 3f9f3b69a78a..000000000000
--- a/pkgs/development/python-modules/pybcrypt/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchPypi
-}:
-
-buildPythonPackage rec {
-  pname = "pybcrypt";
-  version = "0.4";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "5fa13bce551468350d66c4883694850570f3da28d6866bb638ba44fe5eabda78";
-  };
-
-  meta = with stdenv.lib; {
-    description = "bcrypt password hashing and key derivation";
-    homepage = https://code.google.com/p/py-bcrypt2;
-    license = licenses.bsd0;
-  };
-
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1cabba8ea42f..97cf4bb74a09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3740,8 +3740,6 @@ in {
 
   pyblock = callPackage ../development/python-modules/pyblock { };
 
-  pybcrypt = callPackage ../development/python-modules/pybcrypt { };
-
   pyblosxom = callPackage ../development/python-modules/pyblosxom { };
 
   pycapnp = callPackage ../development/python-modules/pycapnp { };
