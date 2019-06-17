From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.bcrypt: add missing libffi dependency
Date: Mon, 17 Jun 2019 12:43:09 +0000
Message-ID: <63326.patch.a38244c3a20d@nixpkgs.nixlore.dev>
In-Reply-To: <63326@nixpkgs.nixlore.dev>
References: <63326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63326/commits/a38244c3a20dad60cfbb3597428d9229807e7d64
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bcrypt/default.nix         | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 28cd08fb0fc3..a8064791ac90 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -1,23 +1,24 @@
-{ stdenv, buildPythonPackage, isPyPy, fetchPypi
+{ lib, buildPythonPackage, isPyPy, fetchPypi
+, libffi
 , cffi, pycparser, mock, pytest, py, six }:
 
-with stdenv.lib;
-
 buildPythonPackage rec {
-  version = "3.1.6";
   pname = "bcrypt";
+  version = "3.1.6";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "44636759d222baa62806bbceb20e96f75a015a6381690d1bc2eda91c01ec02ea";
   };
-  buildInputs = [ pycparser mock pytest py ];
-  propagatedBuildInputs = [ six ] ++ optional (!isPyPy) cffi;
 
-  meta = {
-    maintainers = with maintainers; [ domenkozar ];
+  buildInputs = [ libffi pycparser mock pytest py ];
+
+  propagatedBuildInputs = [ six ] ++ lib.optional (!isPyPy) cffi;
+
+  meta = with lib; {
     description = "Modern password hashing for your software and your servers";
-    license = licenses.asl20;
     homepage = https://github.com/pyca/bcrypt/;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ domenkozar ];
   };
 }
