From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add myself as maintainer
Date: Sat, 06 Apr 2019 14:22:47 +0000
Message-ID: <59070.patch.9cb25a99f158@nixpkgs.nixlore.dev>
In-Reply-To: <59070@nixpkgs.nixlore.dev>
References: <59070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59070/commits/9cb25a99f158e778e70d9d9795ed3b1dcf92f2c8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/papis/default.nix            | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
index 891b5a2a53c4..d9be946900cb 100644
--- a/pkgs/development/python-modules/papis/default.nix
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -1,8 +1,13 @@
-{ lib, fetchFromGitHub, fetchpatch
-, python3, xdg_utils
+{ lib, buildPythonPackage, fetchFromGitHub, fetchpatch, xdg_utils
+, requests, filetype, pyparsing, configparser, arxiv2bib
+, pyyaml, chardet, beautifulsoup4, colorama, bibtexparser
+, pylibgen, click, python-slugify, habanero, isbnlib
+, prompt_toolkit, pygments
+#, optional, dependencies
+, jinja2, whoosh, pytest
 }:
 
-python3.pkgs.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "papis";
   version = "0.8.2";
 
@@ -14,7 +19,7 @@ python3.pkgs.buildPythonPackage rec {
     sha256 = "0sa4hpgjvqkjcmp9bjr27b5m5jg4pfspdc8nf1ny80sr0kzn72hb";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = [
     requests filetype pyparsing configparser arxiv2bib
     pyyaml chardet beautifulsoup4 colorama bibtexparser
     pylibgen click python-slugify habanero isbnlib
@@ -23,7 +28,7 @@ python3.pkgs.buildPythonPackage rec {
     jinja2 whoosh
   ];
 
-  checkInputs = (with python3.pkgs; [
+  checkInputs = ([
     pytest
   ]) ++ [
     xdg_utils
@@ -39,6 +44,6 @@ python3.pkgs.buildPythonPackage rec {
     description = "Powerful command-line document and bibliography manager";
     homepage = http://papis.readthedocs.io/en/latest/;
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.nico202 ];
+    maintainers = with lib.maintainers; [ nico202 teto ];
   };
 }
