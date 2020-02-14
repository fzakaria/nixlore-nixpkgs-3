From: "brano543" <brano543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] corrected postgresql support for gdal 3.0+
Date: Fri, 14 Feb 2020 21:47:54 +0000
Message-ID: <80127.rc379660164@nixpkgs.nixlore.dev>
In-Reply-To: <80127.rc379649735@nixpkgs.nixlore.dev>
References: <80127@nixpkgs.nixlore.dev> <80127.rc379649735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80127#discussion_r379660164
X-GitHub-Login: brano543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -20,22 +20,22 @@ stdenv.mkDerivation rec {
> [...]
>      "--with-expat=${expat.dev}"
>      "--with-jpeg=${libjpeg.dev}"
>      "--with-libtiff=${libtiff.dev}" # optional (without largetiff support)
>      "--with-png=${libpng.dev}"      # optional
>      "--with-poppler=${poppler.dev}" # optional
>      "--with-libz=${zlib.dev}"       # optional
> -    "--with-pg=${postgresql}/bin/pg_config"
> +    "--with-pg=yes"		    # since gdal 3.0 doesn't use ${postgresql}/bin/pg_config

For my local development I am using nixfmt (https://github.com/serokell/nixfmt), but I didn't want to change the whole file. Reading all of your comments seems like it is inevitable. I will do the adjustments tomorrow.
