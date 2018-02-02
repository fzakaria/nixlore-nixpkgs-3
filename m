From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python CAN support
Date: Fri, 02 Feb 2018 10:57:30 +0000
Message-ID: <34473.c362555427@nixpkgs.nixlore.dev>
In-Reply-To: <34473@nixpkgs.nixlore.dev>
References: <34473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34473#issuecomment-362555427
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following enables `canmatrix` tests. Because PyPI doesn't ship the `test/` directory, `fetchFromGitHub` is used.
```diff
diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
index c62c43dc2df..6409010aa3e 100644
--- a/pkgs/development/python-modules/canmatrix/default.nix
+++ b/pkgs/development/python-modules/canmatrix/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , lxml
 , xlwt
 , xlrd
@@ -14,9 +14,11 @@ buildPythonPackage rec {
   version = "0.6";
   name = "${pname}-${version}";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1jv0ry3qrrkjc32a0lwznf7ix8wl2s5lccqsqcyxnr89qbkjapqb";
+  src = fetchFromGitHub {
+    owner = "ebroecker";
+    repo = pname;
+    rev = version;
+    sha256 = "1lb0krhchja2jqfsh5lsfgmqcchs1pd38akvc407jfmll96f4yqz";
   };
 
   propagatedBuildInputs =
@@ -28,6 +30,11 @@ buildPythonPackage rec {
       future
     ];
 
+  checkPhase = ''
+    cd test
+    python ./test.py
+  '';
+
   meta = with lib; {
     homepage = https://github.com/ebroecker/canmatrix;
     description = "Support and convert several CAN (Controller Area Network) database formats .arxml .dbc .dbf .kcd .sym fibex xls(x)";
```
However, I don't know what the expected outcome is. Their travis build more or less show the same output as this does.
