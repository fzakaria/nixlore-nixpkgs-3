From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Mon, 04 Jun 2018 18:05:58 +0000
Message-ID: <41328.c394446146@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-394446146
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried the following, but none of them run any tests:
```diff
diff --git a/pkgs/development/python-modules/voluptuous-serialize/default.nix b/pkgs/development/python-modules/voluptuous-serialize/default.nix
index f899e869758..7954ab15155 100644
--- a/pkgs/development/python-modules/voluptuous-serialize/default.nix
+++ b/pkgs/development/python-modules/voluptuous-serialize/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, voluptuous }:
+{ stdenv, buildPythonPackage, fetchFromGitHub, voluptuous, pytest, python }:
 
 buildPythonPackage rec  {
   pname = "voluptuous-serialize";
@@ -15,6 +15,20 @@ buildPythonPackage rec  {
     voluptuous
   ];
 
+  checkInputs = [
+    pytest
+  ];
+
+  checkPhase = ''
+    ${python.interpreter} -m unittest discover -s ./tests -p ./tests/test_lib.py
+    ${python.interpreter} -m unittest discover -p tests/test_lib.py
+    ${python.interpreter} -m unittest discover
+    ${python.interpreter} -m unittest tests/test_lib.py
+    ${python.interpreter} tests/test_lib.py
+    ${python.interpreter} -m unittest
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://github.com/balloob/voluptuous-serialize;
     license = licenses.asl20;
```

So I have no idea what more to try...
