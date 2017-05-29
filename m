From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cernlib: init at 2006
Date: Mon, 29 May 2017 03:24:39 +0000
Message-ID: <26179.rc118861021@nixpkgs.nixlore.dev>
In-Reply-To: <26179.rc118847031@nixpkgs.nixlore.dev>
References: <26179@nixpkgs.nixlore.dev> <26179.rc118847031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26179#discussion_r118861021
X-GitHub-Login: Ericson2314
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

If it's a compiler you want it to be the native one. Eventually the libs will hopefully be separated out, but for now that should work (it certainly will work with non-cross).

GNU Make should be a build-time dep because it runs on the build platform (host -> build, so -1), gfortran likewise because that and because it targets our host platform (target -> host, also -1). Normal run-time deps run on the run are host platform (host -> host, so 0).
