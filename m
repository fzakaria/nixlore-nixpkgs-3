From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sun, 25 Nov 2018 14:08:26 +0000
Message-ID: <50951.rc236074698@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236070030@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236070030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236074698
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    # required
> +    six pyshp shapely geos proj numpy
> +
> +    # optional
> +    gdal pillow matplotlib pyepsg pykdtree scipy fiona
> +  ] ++ lib.optionals (!isPy37) [ owslib ]; # owslib is broken with python3.7

Yep, locally it worked both for python 3.6 and 3.7.
