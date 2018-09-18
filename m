From: "Yury G. Kudryashov" <urkud@urkud.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python.pkgs.cython: 0.28.3 -> 0.28.5
Date: Tue, 18 Sep 2018 23:36:37 +0000
Message-ID: <46875.patch.566ce68b06e2@nixpkgs.nixlore.dev>
In-Reply-To: <46875@nixpkgs.nixlore.dev>
References: <46875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46875/commits/566ce68b06e23f0a4d77f62069ecf673f462ff52
X-GitHub-Login: urkud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix test failure with Python 3.7
---
 pkgs/development/python-modules/Cython/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
index de5eaea842b2..6c8c8f03bc6e 100644
--- a/pkgs/development/python-modules/Cython/default.nix
+++ b/pkgs/development/python-modules/Cython/default.nix
@@ -25,11 +25,11 @@ let
 
 in buildPythonPackage rec {
   pname = "Cython";
-  version = "0.28.3";
+  version = "0.28.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1aae6d6e9858888144cea147eb5e677830f45faaff3d305d77378c3cba55f526";
+    sha256 = "b64575241f64f6ec005a4d4137339fb0ba5e156e826db2fdb5f458060d9979e0";
   };
 
   nativeBuildInputs = [
@@ -51,11 +51,10 @@ in buildPythonPackage rec {
   doCheck = !stdenv.isDarwin;
 
   patches = [
-    # The following is in GitHub in 0.28.3 but not in the `sdist`.
-    # https://github.com/cython/cython/issues/2319
     (fetchpatch {
-      url = https://github.com/cython/cython/commit/c485b1b77264c3c75d090a3c526de24966830d42.patch;
-      sha256 = "1p6jj9rb097kqvhs5j5127sj5zy18l7x9v0p478cjyzh41khh9r0";
+      name = "Cython-fix-test-py3.7.patch";
+      url = https://github.com/cython/cython/commit/eae37760bfbe19e7469aa41269480b84ce12b6cd.patch;
+      sha256 = "0irk53psrs05kzzlvbfv7s3q02x5lsnk5qrv0zd1ra3mw2sfyym6";
     })
   ];
 
