From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Wed, 31 Jul 2019 01:45:23 +0000
Message-ID: <64047.rc309009729@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc307559337@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc307559337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r309009729
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +35,43 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
> +  installPhase = ''
> +    ${python.interpreter} setup.py install --skip-build --prefix=$out
> +    wrapPythonPrograms
> +  '';
> +
> +  passthru = { inherit wxGTK openglSupport; };

Also copied from https://github.com/NixOS/nixpkgs/blob/3c6ec09222efe40461a5536e5df26f3e7031ae04/pkgs/development/python-modules/wxPython/3.0.nix
