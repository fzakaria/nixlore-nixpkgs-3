From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Mon, 26 Nov 2018 12:47:38 +0000
Message-ID: <50951.rc236240234@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236200671@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236200671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236240234
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, pytest, filelock, mock, pep8
> +, cython, isPy37, glibcLocales
> +, six, pyshp, shapely, geos, proj, numpy
> +, gdal, pillow, matplotlib, pyepsg, pykdtree, scipy, owslib, fiona
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "cartopy";

You're referring to https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236031890. I must admit I probably never read that section of the manual. Personally, I don't think package names are of any importance compared to attribute names and I'd still prefer a single `pname`. What does @FRidh think?
