From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Tue, 02 Jul 2019 07:14:35 +0000
Message-ID: <64047.rc299333098@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299271475@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299271475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r299333098
X-GitHub-Login: tbenst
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

@jonringer the --skip-build and --prefix are specific to wxPython. I tried installFlags but didn't get it working. Also, this is a module, not an application.
