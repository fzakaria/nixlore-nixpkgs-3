From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.chevron: init at 0.13.1
Date: Mon, 08 Apr 2019 02:50:23 +0000
Message-ID: <59088.c480665200@nixpkgs.nixlore.dev>
In-Reply-To: <59088@nixpkgs.nixlore.dev>
References: <59088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59088#issuecomment-480665200
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually didn't see the tests being ran in the output.

`buildPython*` does the following for packages that use setuptools
https://github.com/NixOS/nixpkgs/blob/2fcb11a2442b27834db87b2f62511037c31b5e36/pkgs/development/interpreters/python/build-python-package-setuptools.nix#L34

Looks like we actually just need to use a particular file

```diff
diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
index 39fb9d464d0..04de410df68 100644
--- a/pkgs/development/python-modules/chevron/default.nix
+++ b/pkgs/development/python-modules/chevron/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, python
 }:
 
 buildPythonPackage rec {
@@ -15,6 +16,10 @@ buildPythonPackage rec {
     sha256 = "0l1ik8dvi6bgyb3ym0w4ii9dh25nzy0x4yawf4zbcyvvcb6af470";
   };
 
+  checkPhase = ''
+    ${python.interpreter} test_spec.py
+  '';
+
     meta = with lib; {
     homepage = https://github.com/noahmorrison/chevron;
     description = "A python implementation of the mustache templating language";

```
