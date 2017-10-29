From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: remove $out/bin/__pycache__ in fixup phase
Date: Sun, 29 Oct 2017 09:01:26 +0000
Message-ID: <30915.rc147574591@nixpkgs.nixlore.dev>
In-Reply-To: <30915.patch.06bafbf57ab7@nixpkgs.nixlore.dev>
References: <30915@nixpkgs.nixlore.dev> <30915.patch.06bafbf57ab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30915#discussion_r147574591
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
> @@ -29,4 +29,8 @@ attrs // {
>  
>      runHook postInstall
>    '';
> +
> +  fixupPhase = attrs.fixupPhase or ''
> +    rm -rf $out/bin/__pycache__

Bytecode produces by 2.x and 3.x is different.

```
$ ls -Al $(nix-build -A python2.pkgs.docutils)/bin
total 132
-r-xr-xr-x 1 root root  483 Jan  1  1970 rst2html5.py
-r--r--r-- 1 root root  745 Jan  1  1970 rst2html5.pyc
-r-xr-xr-x 1 root root 1620 Jan  1  1970 .rst2html5.py-wrapped
-r-xr-xr-x 1 root root  482 Jan  1  1970 rst2html.py
-r--r--r-- 1 root root  619 Jan  1  1970 rst2html.pyc
-r-xr-xr-x 1 root root 1073 Jan  1  1970 .rst2html.py-wrapped
-r-xr-xr-x 1 root root  483 Jan  1  1970 rst2latex.py
-r--r--r-- 1 root root  749 Jan  1  1970 rst2latex.pyc
...
```
```
$ ls -Al $(nix-build -A python3.pkgs.docutils)/bin
total 92
dr-xr-xr-x 2 root root 4096 Jan  1  1970 __pycache__
-r-xr-xr-x 1 root root  483 Jan  1  1970 rst2html5.py
-r-xr-xr-x 1 root root 1621 Jan  1  1970 .rst2html5.py-wrapped
-r-xr-xr-x 1 root root  482 Jan  1  1970 rst2html.py
-r-xr-xr-x 1 root root 1074 Jan  1  1970 .rst2html.py-wrapped
-r-xr-xr-x 1 root root  483 Jan  1  1970 rst2latex.py
...
```
Both cases need to be handled.

Then, there is the matter of where to put this function. Whoever uses `buildPythonPackage`, should be able to use this. Even with `format = "other";`. Therefore, I suggest putting this in the `postFixup` of `mk-python-derivation.nix`.
