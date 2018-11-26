From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Mon, 26 Nov 2018 15:01:00 +0000
Message-ID: <50951.rc236287936@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236200671@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236200671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236287936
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

Judging by https://github.com/costrouc/nixpkgs-dev-tools/pull/3/commits/1953ac72be9cd4fdc8ee31be16c7999812c91a15, it seems like we should indeed normalize `pname`s.
