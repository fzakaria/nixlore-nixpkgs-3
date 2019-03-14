From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.xlib: 0.17 -> 0.25, enable tests
Date: Thu, 14 Mar 2019 10:17:17 +0000
Message-ID: <57621.rc265499736@nixpkgs.nixlore.dev>
In-Reply-To: <57621.patch.5a302b2005ac@nixpkgs.nixlore.dev>
References: <57621@nixpkgs.nixlore.dev> <57621.patch.5a302b2005ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57621#discussion_r265499736
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
> @@ -3,24 +3,32 @@
> [...]
> -  propagatedBuildInputs = [ six setuptools_scm pkgs.xorg.libX11 ];
> +  checkPhase = ''
> +    python runtests.py
> +  '';
> +
> +  checkInputs = [ mock nose utillinux /* mcookie */ xorg.xauth xorg.xorgserver /* xvfb */ ];
> +  buildInputs = [ setuptools_scm ];
> +  propagatedBuildInputs = [ six xorg.libX11 ];

`libX11` probably belongs in `buildInputs`
