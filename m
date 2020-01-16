From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cfn-flip: 1.1.0.post1 -> 1.2.2
Date: Thu, 16 Jan 2020 22:00:40 +0000
Message-ID: <77788.rc367672760@nixpkgs.nixlore.dev>
In-Reply-To: <77788.rc367255419@nixpkgs.nixlore.dev>
References: <77788@nixpkgs.nixlore.dev> <77788.rc367255419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77788#discussion_r367672760
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-flip/default.nix b/pkgs/development/python-modules/cfn-flip/default.nix
> @@ -1,25 +1,39 @@
> [...]
> +    click
> +    pyyaml
> +    six
> +  ];
>  
> -  # No tests in Pypi
> +  # No tests in PyPi
>    doCheck = false;

@jonringer 

Applied the following changes, test are exactly the same as in the tox.ini file for the source repository

```diff
diff --git a/pkgs/development/python-modules/cfn-flip/default.nix b/pkgs/development/python-modules/cfn-flip/default.nix
index 12ebbfe076a..4b9ce6e9027 100644
--- a/pkgs/development/python-modules/cfn-flip/default.nix
+++ b/pkgs/development/python-modules/cfn-flip/default.nix
@@ -1,9 +1,12 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
+{ buildPythonPackage
+, fetchFromGitHub
+, lib
 
 # pythonPackages
 , click
+, pytest
+, pytestcov
+, pytestrunner
 , pyyaml
 , six
 }:
@@ -12,10 +15,11 @@ buildPythonPackage rec {
   pname = "cfn-flip";
   version = "1.2.2";
 
-  src = fetchPypi {
-    pname = "cfn_flip";
-    inherit version;
-    sha256 = "05n5vvc5lqdzssgyb8kvb23byavs84ww4vbylaj13kakxxn05pcd";
+  src = fetchFromGitHub {
+    owner = "awslabs";
+    repo = "aws-cfn-template-flip";
+    rev = version;
+    sha256 = "05fk725a1i3zl3idik2hxl3w6k1ln0j33j3jdq1gvy1sfyc79ifm";
   };
 
   propagatedBuildInputs = [
@@ -24,8 +28,20 @@ buildPythonPackage rec {
     six
   ];
 
-  # No tests in PyPi
-  doCheck = false;
+  checkInputs = [
+    pytest
+    pytestcov
+    pytestrunner
+  ];
+
+  checkPhase = ''
+    py.test \
+      --cov=cfn_clean \
+      --cov=cfn_flip \
+      --cov=cfn_tools \
+      --cov-report term-missing \
+      --cov-report html
+  '';
 
   meta = with lib; {
     description = "Tool for converting AWS CloudFormation templates between JSON and YAML formats";
```
