From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Mon, 26 Nov 2018 12:40:31 +0000
Message-ID: <50951.rc236238130@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236200671@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236200671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236238130
X-GitHub-Login: mredaelli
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

Ehm, this would basically undo another change that was requested earlier by @worldofpeace .
It starts to feel like this review is not converging :D
