From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "pep8: replaced by pycodestyle (package was renamed)"
Date: Sat, 01 Oct 2016 15:03:31 +0000
Message-ID: <19132.patch.e493c8406cc5@nixpkgs.nixlore.dev>
In-Reply-To: <19132@nixpkgs.nixlore.dev>
References: <19132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19132/commits/e493c8406cc514801941ed0f116562e2989c1d7b
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0986a17edada11da1a910e2a015a4c57ad1279f2.

----

pycodestyle and pep8 are not api compatible so the alias adds little
value.

Packages that are compatible with pycodestyle should be updated to use
the new version on a per package basis.
---
 pkgs/top-level/python-packages.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 121583f6a04b..f3950406f645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10537,8 +10537,6 @@ in modules // {
     };
   };
 
-  pep8 = self.pycodestyle;
-
   flake8 = buildPythonPackage rec {
     name = "flake8-${version}";
     version = "3.0.4";
@@ -17601,6 +17599,23 @@ in modules // {
     };
   };
 
+  pep8 = buildPythonPackage rec {
+    name = "pep8-${version}";
+    version = "1.7.0";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pep8/${name}.tar.gz";
+      sha256 = "a113d5f5ad7a7abacef9df5ec3f2af23a20a28005921577b15dd584d099d5900";
+    };
+
+    meta = {
+      homepage = "http://pep8.readthedocs.org/";
+      description = "Python style guide checker";
+      license = licenses.mit;
+      maintainers = with maintainers; [ garbas ];
+    };
+  };
+
   pep257 = buildPythonPackage rec {
     name = "pep257-${version}";
     version = "0.3.2";
