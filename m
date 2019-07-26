From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 26 Jul 2019 02:01:52 +0000
Message-ID: <64047.rc307563675@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc307556184@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc307556184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r307563675
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +35,43 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
> +  buildPhase = ''
> +  python build.py -v --use_syswx dox etg --nodoc sip build_py
> +  '';
> +
> +  installPhase = ''
> +    ${python.interpreter} setup.py install --skip-build --prefix=$out

In our generic builder we use a following:
https://github.com/NixOS/nixpkgs/blob/fd2b2b5cd56a5be788fa88dcd9605a3a5bb5ecc7/pkgs/development/interpreters/python/build-python-package-setuptools.nix#L33
