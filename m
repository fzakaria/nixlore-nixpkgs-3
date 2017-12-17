From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] fixup! pythonPackages.pyparser: init at 1.0
Date: Sun, 17 Dec 2017 14:34:54 +0000
Message-ID: <32760.patch.60974cbf96a8@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/60974cbf96a8cec010fce5619337a32cee0e9ab4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyparser/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyparser/default.nix b/pkgs/development/python-modules/pyparser/default.nix
index 5d5f7ca595c2..a6c9ec8d7b22 100644
--- a/pkgs/development/python-modules/pyparser/default.nix
+++ b/pkgs/development/python-modules/pyparser/default.nix
@@ -1,11 +1,10 @@
-{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, python3Packages }:
+{ buildPythonPackage, fetchPypi, fetchpatch, python, stdenv, pythonPackages }:
 
 let
   # pyparser only builds with parse == 1.6.5
   parse = buildPythonPackage rec {
     pname = "parse";
     version = "1.6.5";
-    name = "${pname}-${version}";
 
     src = fetchPypi {
       inherit pname version;
@@ -35,14 +34,13 @@ in
 buildPythonPackage rec {
   pname = "pyparser";
   version = "1.0";
-  name = "${pname}-${version}";
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1x8jp48kzxav3l1il5xz61hyxbs4q6f24ifmvz554afxmcnnxdyi";
   };
 
-  buildInputs = with python3Packages; [
+  buildInputs = with pythonPackages; [
     parse
   ];
 
@@ -53,7 +51,6 @@ buildPythonPackage rec {
     description = "A collection of classes to make it easier to parse text data in a pythonic way";
     license     = stdenv.lib.licenses.mit;
     maintainers = with stdenv.lib.maintainers; [ matthiasbeyer ];
-    platforms   = stdenv.lib.platforms.unix;
   };
 }
 
