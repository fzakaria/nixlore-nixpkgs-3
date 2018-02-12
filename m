From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: ignore timeout in tests
Date: Mon, 12 Feb 2018 09:29:18 +0000
Message-ID: <34858.c364868946@nixpkgs.nixlore.dev>
In-Reply-To: <34858@nixpkgs.nixlore.dev>
References: <34858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34858#issuecomment-364868946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose the following changes:
```diff
diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
index 981427e46f3..865b8c02fef 100644
--- a/pkgs/development/python-modules/pynacl/default.nix
+++ b/pkgs/development/python-modules/pynacl/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, pytest, coverage, libsodium, cffi, six, hypothesis}:
+{ lib, buildPythonPackage, fetchFromGitHub, isPyPy, pytest, libsodium, cffi, six, hypothesis }:
 
 buildPythonPackage rec {
   pname = "pynacl";
@@ -11,17 +11,21 @@ buildPythonPackage rec {
     sha256 = "0z9i1z4hjzmp23igyhvg131gikbrr947506lwfb3fayf0agwfv8f";
   };
 
-  #set timeout to unlimited, remove deadline from tests, see https://github.com/pyca/pynacl/issues/370
+  # set timeout to unlimited, remove deadline from tests, see https://github.com/pyca/pynacl/issues/370
   patches = [ ./pynacl-no-timeout-and-deadline.patch ];
 
-  checkInputs = [ pytest coverage hypothesis ];
-  propagatedBuildInputs = [ libsodium cffi six ];
+  checkInputs = [ pytest hypothesis ];
+  propagatedBuildInputs = [ libsodium six ] ++ lib.optional (!isPyPy) cffi;
+
+  preBuild = ''
+    export SODIUM_INSTALL=system
+  '';
 
   checkPhase = ''
-    coverage run --source nacl --branch -m pytest
+    py.test
   '';
   
-  meta = with stdenv.lib; {
+  meta = with lib; {
     maintainers = with maintainers; [ va1entin ];
     description = "Python binding to the Networking and Cryptography (NaCl) library";
     homepage = https://github.com/pyca/pynacl/;
```
I can't actually test with PyPy because hypothesis depends on configparser, which isn't supported for PyPy. That must still be fixed somehow :)
But pynacl's setup.py clearly states it is compatible with PyPy 2.7.

Either you incorporate the changes into your PR @va1entin or @FRidh merges this one and I open a new one.
