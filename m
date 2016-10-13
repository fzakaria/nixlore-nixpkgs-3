From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable python support on darwin
Date: Thu, 13 Oct 2016 08:16:55 +0000
Message-ID: <19474.rc83163699@nixpkgs.nixlore.dev>
In-Reply-To: <19474.patch.5368a7920c7d@nixpkgs.nixlore.dev>
References: <19474@nixpkgs.nixlore.dev> <19474.patch.5368a7920c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19474#discussion_r83163699
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -33,7 +34,7 @@ composableDerivation.composableDerivation {} (fixed: rec {
>      "--with-pg=${postgresql}/bin/pg_config"
>      "--with-mysql=${mysql.lib.dev}/bin/mysql_config"
>      "--with-geotiff=${libgeotiff}"
> -    "--with-python"               # optional
> +    "--with-python${if pythonSupport then "" else "=no"}"

perhaps be explicit and add `yes` ?
