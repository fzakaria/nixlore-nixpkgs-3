From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: init at 2006
Date: Sun, 28 May 2017 22:36:19 +0000
Message-ID: <26179.rc118851271@nixpkgs.nixlore.dev>
In-Reply-To: <26179.rc118847031@nixpkgs.nixlore.dev>
References: <26179@nixpkgs.nixlore.dev> <26179.rc118847031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26179#discussion_r118851271
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/cernlib/default.nix b/pkgs/development/libraries/physics/cernlib/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  name = "cernlib-${version}";
> +
> +  src = fetchurl {
> +    url = "http://cernlib.web.cern.ch/cernlib/download/${version}_source/tar/${version}_src.tar.gz";
> +    sha256 = "0awla1rl96z82br7slcmg8ks1d2a7slk6dj79ywb871j2ksi3fky";
> +  };
> +
> +  buildInputs = with xorg; [ gfortran gnumake imake makedepend motif libX11 libXft libXt ];

This should also link to gfortran libraries.

I don't understand how cross-compilation works in nixpkgs. How for gmake parameter we will get a derivation with host-compatible "make" and for motif we will get the target-compatible libraries.
