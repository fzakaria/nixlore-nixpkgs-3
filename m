From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: init at 2.2.0
Date: Fri, 24 Mar 2017 10:21:24 +0000
Message-ID: <24278.rc107872137@nixpkgs.nixlore.dev>
In-Reply-To: <24278.patch.e2e3036b33fc@nixpkgs.nixlore.dev>
References: <24278@nixpkgs.nixlore.dev> <24278.patch.e2e3036b33fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24278#discussion_r107872137
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/eccodes/default.nix b/pkgs/development/libraries/eccodes/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ netcdf
> +                  openjpeg
> +                  gfortran
> +                ];
> +  propagatedBuildInputs = stdenv.lib.optionals enablePython [

You can remove stdenv.lib here and in meta and put with stdenv.lib; at top
