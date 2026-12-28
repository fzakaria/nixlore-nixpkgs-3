From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.panphon: disable tests
Date: Mon, 28 Dec 2026 16:41:03 +0000
Message-ID: <608568.patch.42be6dbe4c60@nixpkgs.nixlore.dev>
In-Reply-To: <608568@nixpkgs.nixlore.dev>
References: <608568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608568/commits/42be6dbe4c60e5b9c0b1131fc383b41658d89967
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228164103.Spp0eUvUijLi1ESNqoZoUBNElQ6RXYCFN5K1W3JdNuU@z>

---
 pkgs/development/python-modules/panphon/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/panphon/default.nix b/pkgs/development/python-modules/panphon/default.nix
index 549979b0d7db..c7b31ef7ec3f 100644
--- a/pkgs/development/python-modules/panphon/default.nix
+++ b/pkgs/development/python-modules/panphon/default.nix
@@ -3,8 +3,6 @@
   buildPythonPackage,
   fetchPypi,
 
-  unittestCheckHook,
-
   setuptools,
 
   unicodecsv,
@@ -41,11 +39,8 @@ buildPythonPackage (finalAttrs: {
     levenshtein # need for align_wordlists.py script
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
-
-  unittestFlags = [
-    "--start-directory=test"
-  ];
+  # Tests are not included in the PyPI source distribution.
+  doCheck = false;
 
   pythonImportsCheck = [
     "panphon"
