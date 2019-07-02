From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 01:18:06 +0000
Message-ID: <64047.rc299271475@nixpkgs.nixlore.dev>
In-Reply-To: <64047.patch.3c6ec09222ef@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.patch.3c6ec09222ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299271475
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +37,43 @@ buildPythonPackage rec {
> [...]
> +
> +  buildPhase = ''
> +  python build.py -v --use_syswx dox etg --nodoc sip build_py
> +  '';
> +
> +  installPhase = ''
> +    ${python3.interpreter} setup.py install --skip-build --prefix=$out
> +    wrapPythonPrograms

I think this is taken care of by the default pythonBuildPackage, should be able to remove your installPhase altogether.

Otherwise, there this is a buildPythonApplication; which may suit your needs better.
