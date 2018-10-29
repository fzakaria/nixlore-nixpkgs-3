From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 22:30:22 +0000
Message-ID: <49342.rc229121747@nixpkgs.nixlore.dev>
In-Reply-To: <49342.rc228886238@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev> <49342.rc228886238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#discussion_r229121747
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trueskill/default.nix b/pkgs/development/python-modules/trueskill/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    six
> +  ];
> +
> +  # Can't build distribute #49340
> +  doCheck = false;

You could do
```diff
diff --git a/pkgs/development/python-modules/trueskill/default.nix b/pkgs/development/python-modules/trueskill/default.nix
index 12e4b03ede6..3b48fbe9d47 100644
--- a/pkgs/development/python-modules/trueskill/default.nix
+++ b/pkgs/development/python-modules/trueskill/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi
-, six }:
+, six, pytest }:

 buildPythonPackage rec {
   pname = "trueskill";
@@ -14,8 +14,10 @@ buildPythonPackage rec {
     six
   ];

-  # Can't build distribute #49340
-  doCheck = false;
+  checkInputs = [ pytest ];
+  checkPhase = ''
+    pytest
+  '';

   meta = with stdenv.lib; {
     description = "The video game rating system";
```
fails with
```
==================================== ERRORS ====================================
______________________ ERROR collecting trueskilltest.py _______________________
ImportError while importing test module '/tmp/nix-build-python3.6-trueskill-0.4.5.drv-0/trueskill-0.4.5/trueskilltest.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
trueskilltest.py:6: in <module>
    from almost import Approximate
E   ModuleNotFoundError: No module named 'almost'
```
so to have tests one would also need to package https://pypi.org/project/almost/
