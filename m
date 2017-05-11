From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-typed-ast: 1.0.2 -> 1.0.3
Date: Thu, 11 May 2017 20:40:07 +0000
Message-ID: <25715.patch.8924f00f63c5@nixpkgs.nixlore.dev>
In-Reply-To: <25715@nixpkgs.nixlore.dev>
References: <25715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25715/commits/8924f00f63c5948abaddd37540a6fecfcb8a51d7
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/typed-ast/default.nix        | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/typed-ast/default.nix b/pkgs/development/python-modules/typed-ast/default.nix
index 02a603234205..db2bfeed6b39 100644
--- a/pkgs/development/python-modules/typed-ast/default.nix
+++ b/pkgs/development/python-modules/typed-ast/default.nix
@@ -1,19 +1,24 @@
-{ buildPythonPackage, fetchPypi, isPy3k, lib, pythonOlder }:
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k, pythonOlder }:
+
 buildPythonPackage rec {
   pname = "typed-ast";
-  version = "1.0.2";
+  version = "1.0.3";
   name = "${pname}-${version}";
-  src = fetchPypi{
+
+  src = fetchPypi {
     inherit pname version;
-    sha256 = "13e02b10479ddff07eb546f9638743702ab9b175bfa3cdf2482688df91b5766d";
+    sha256 = "0qlq60jb191xdr66gd7axjidchbbwasd7hgym27i5abyd5wl2637";
   };
+
   # Only works with Python 3.3 and newer;
   disabled = pythonOlder "3.3";
+
   # No tests in archive
   doCheck = false;
-  meta = {
+
+  meta = with stdenv.lib; {
     homepage = "https://pypi.python.org/pypi/typed-ast";
     description = "a fork of Python 2 and 3 ast modules with type comment support";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
   };
 }
