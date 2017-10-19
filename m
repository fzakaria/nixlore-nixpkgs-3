From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.python-fontconfig: use makeFontsCache for test
Date: Thu, 19 Oct 2017 10:34:14 +0000
Message-ID: <30576.patch.c5e629a6680d@nixpkgs.nixlore.dev>
In-Reply-To: <30576@nixpkgs.nixlore.dev>
References: <30576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30576/commits/c5e629a6680da38e22191465e178af8e1c8b200a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-fontconfig/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
index 42192220f89a..35352f2d6470 100644
--- a/pkgs/development/python-modules/python-fontconfig/default.nix
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -1,6 +1,10 @@
-{ lib, buildPythonPackage, fetchPypi, fontconfig, python, freefont_ttf }:
+{ lib, buildPythonPackage, fetchPypi, fontconfig, python, freefont_ttf, makeFontsConf }:
 
-buildPythonPackage rec {
+let
+  fontsConf = makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  };
+in buildPythonPackage rec {
   pname = "Python-fontconfig";
   version = "0.5.1";
   name = "${pname}-${version}";
@@ -10,11 +14,13 @@ buildPythonPackage rec {
     sha256 = "154rfd0ygcbj9y8m32n537b457yijpfx9dvmf76vi0rg4ikf7kxp";
   };
 
-  propagatedBuildInputs = [ fontconfig ];
+  FONTCONFIG_FILE = fontsConf;
 
-  buildInputs = [ freefont_ttf ];
+  propagatedBuildInputs = [ fontconfig ];
 
-  checkPhase = "echo y | ${python.interpreter} test/test.py";
+  checkPhase = ''
+    echo y | ${python.interpreter} test/test.py
+  '';
 
   meta = {
     homepage = https://github.com/Vayn/python-fontconfig;
