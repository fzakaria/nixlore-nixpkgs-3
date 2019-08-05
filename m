From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aws-sam-cli: 0.16.1 -> 0.22.0
Date: Mon, 05 Aug 2019 21:56:29 +0000
Message-ID: <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
In-Reply-To: <66125@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125/commits/2a7a9a395405730f720b45ff51bfff000a1c0c1a
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/aws-sam-cli/default.nix | 41 ++++++++++++-------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
index 0e511271e1c1..d3f76a19a56f 100644
--- a/pkgs/development/tools/aws-sam-cli/default.nix
+++ b/pkgs/development/tools/aws-sam-cli/default.nix
@@ -1,23 +1,27 @@
 { lib
-, python
+, python3
 }:
 
 let
-  py = python.override {
+  py = python3.override {
     packageOverrides = self: super: {
-      click = super.click.overridePythonAttrs (oldAttrs: rec {
-        version = "6.7";
+      jsonschema = super.jsonschema.overridePythonAttrs (oldAttrs: rec {
+        version = "3.0.2";
         src = oldAttrs.src.override {
           inherit version;
-          sha256 = "f15516df478d5a56180fbf80e68f206010e6d160fc39fa508b65e035fd75130b";
+          sha256 = "03anb4ljl624lixrsaxfi7i1iwavw39sd8cfkhcy0dr2dixjnjld";
         };
+        nativeBuildInputs = with super; [ setuptools_scm ];
+        propagatedBuildInputs = with super; [ attrs setuptools importlib-metadata pyrsistent six ];
+        checkInputs = with super; [ twisted pytest ];
+        checkPhase = ''pytest --ignore=jsonschema/tests/test_validators.py'';
       });
 
       aws-sam-translator = super.aws-sam-translator.overridePythonAttrs (oldAttrs: rec {
-        version = "1.10.0";
+        version = "1.14.0";
         src = oldAttrs.src.override {
           inherit version;
-          sha256 = "0e1fa094c6791b233f5e73f2f0803ec6e0622f2320ec5a969f0986855221b92b";
+          sha256 = "1cghn1m7ana9s8kyg61dwp9mrism5l04vy5rj1wnmksz8vzmnq9w";
         };
       });
     };
@@ -26,14 +30,13 @@ let
 in
 
 with py.pkgs;
-
 buildPythonApplication rec {
   pname = "aws-sam-cli";
-  version = "0.16.1";
+  version = "0.22.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2dd68800723c76f52980141ba704e105d77469b6ba465781fbc9120e8121e76c";
+    sha256 = "1flbvqlj5llz7nrszmcf00v2a1pa36alv90r1l8lwn8zid5aabkn";
   };
 
   # Tests are not included in the PyPI package
@@ -49,16 +52,16 @@ buildPythonApplication rec {
     docker
     flask
     idna
-    pathlib2
+    jsonschema
     requests
     serverlessrepo
     six
-  ];
+  ] ++ lib.optionals python3.isPy27 [ enum34 pathlib2 ];
 
   postPatch = ''
-    substituteInPlace requirements/base.txt --replace "requests==2.20.1" "requests==2.22.0"
-    substituteInPlace requirements/base.txt --replace "six~=1.11.0" "six~=1.12.0"
-    substituteInPlace requirements/base.txt --replace "PyYAML~=3.12" "PyYAML~=5.1"
+    substituteInPlace requirements/base.txt --replace "requests==2.22.0" "requests~=2.22"
+    substituteInPlace requirements/base.txt --replace "six~=1.11.0" "six~=1.11"
+    substituteInPlace requirements/base.txt --replace "PyYAML~=3.12" "PyYAML"
   '';
 
   meta = with lib; {
@@ -66,5 +69,13 @@ buildPythonApplication rec {
     description = "CLI tool for local development and testing of Serverless applications";
     license = licenses.asl20;
     maintainers = with maintainers; [ andreabedini dhkl ];
+
+    longDescription = ''
+      The AWS Serverless Application Model (SAM) is an open-source framework
+      for building serverless applications. It provides shorthand syntax
+      to express functions, APIs, databases, and event source mappings.
+      With just a few lines of configuration, you can define the application
+      you want and model it.
+    '';
   };
 }
