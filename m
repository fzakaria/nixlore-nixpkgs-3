From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pythonPackages.rply: enable tests
Date: Wed, 01 Nov 2017 09:55:39 +0000
Message-ID: <31079.patch.09bdae2dd772@nixpkgs.nixlore.dev>
In-Reply-To: <31079@nixpkgs.nixlore.dev>
References: <31079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31079/commits/09bdae2dd77257c659ebf0595562ea939d73b79e
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rply/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rply/default.nix b/pkgs/development/python-modules/rply/default.nix
index 91f802912143..912b3fd6ab06 100644
--- a/pkgs/development/python-modules/rply/default.nix
+++ b/pkgs/development/python-modules/rply/default.nix
@@ -1,17 +1,24 @@
-{ stdenv, fetchurl, buildPythonPackage, appdirs }:
+{ stdenv, pytest, fetchFromGitHub, buildPythonPackage, appdirs }:
 
 buildPythonPackage rec {
   pname = "rply";
   name = "${pname}-${version}";
   version = "0.7.5";
 
-  src = fetchurl {
-    url = "mirror://pypi/r/rply/${name}.tar.gz";
-    sha256 = "0lv428895zxsz43968qx0q9bimwqnfykndz4dpjbq515w2gvzhjh";
+  src = fetchFromGitHub {
+    owner = "alex";
+    repo = "rply";
+    rev = "v${version}";
+    sha256 = "0v05gdy5dval30wvz96lywvz2jyf000dp0pnrd1lwdx3cyywq659";
   };
 
   buildInputs = [ appdirs ];
 
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    HOME=$(mktemp -d) py.test tests
+  '';
+
   meta = with stdenv.lib; {
     description = "A python Lex/Yacc that works with RPython";
     homepage = https://github.com/alex/rply;
