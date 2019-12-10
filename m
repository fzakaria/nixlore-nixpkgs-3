From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Tue, 10 Dec 2019 18:39:42 +0000
Message-ID: <74619.c564173225@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-564173225
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so it still seems to me like setuptools-check-hook uses the wrong Python environment to run the test suite and it only works by accident for most packages.

I fixed another package with this diff

```
diff --git a/nix/eliot.nix b/nix/eliot.nix
index f6d6b3061..c76864101 100644
--- a/nix/eliot.nix
+++ b/nix/eliot.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchPypi, zope_interface, pyrsistent, boltons
-, hypothesis, testtools, pytest }:
+, hypothesis, testtools, pytest, python }:
 buildPythonPackage rec {
   pname = "eliot";
   version = "1.7.0";
@@ -19,6 +19,14 @@ buildPythonPackage rec {
   checkInputs = [ testtools pytest hypothesis ];
   propagatedBuildInputs = [ zope_interface pyrsistent boltons ];
 
+  dontUseSetuptoolsCheck = true;
+  installCheckPhase =
+  let
+    pyenv = python.withPackages (ps: propagatedBuildInputs ++ checkInputs);
+  in ''
+  ${pyenv}/bin/pytest
+  '';
+
   meta = with lib; {
     homepage = https://github.com/itamarst/eliot/;
     description = "Logging library that tells you why it happened";
```

but I don't yet see how to apply this more generally since setuptools-check-hook.sh doesn't know what `checkInputs` or `propagatedBuildInputs` are, and also it is a shell script so it can't exactly use `python.withPackages`.

I guess the plumbing at some higher level needs to be fixed.  It would be nice to have some indication that this is the right direction, though, before I go very much further on it (and the per-package fix is going to remove the *immediate* blocker for me).
