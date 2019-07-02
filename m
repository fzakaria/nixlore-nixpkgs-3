From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 20:05:35 +0000
Message-ID: <64047.rc299662187@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299364493@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299364493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299662187
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +35,43 @@ buildPythonPackage rec {
> [...]
> +        ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-2.0.so"),
> +        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
> +        ("appsvc",     None)
> +      ]}'
> +  '';
> +
> +  buildPhase = ''
> +  python build.py -v --use_syswx dox etg --nodoc sip build_py

Thanks @FRidh! When I add `python build.py bdist_wheel` to the end of buildPhase, I get:
```
File "setup.py", line 15, in <module>
    from setuptools                     import setup, find_packages
ModuleNotFoundError: No module named 'setuptools'
```
Per the manual, I tried adding `setuptools_scm` to `nativeBuildInputs` and `setuptools` to `propogatedBuildInputs`, but the error is unchanged.
