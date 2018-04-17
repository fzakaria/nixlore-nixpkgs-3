From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: Compile with libLAS
Date: Tue, 17 Apr 2018 05:41:36 +0000
Message-ID: <39027.rc181956894@nixpkgs.nixlore.dev>
In-Reply-To: <39027.patch.406e20b8329b@nixpkgs.nixlore.dev>
References: <39027@nixpkgs.nixlore.dev> <39027.patch.406e20b8329b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39027#discussion_r181956894
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libLAS/default.nix b/pkgs/development/libraries/libLAS/default.nix
> @@ -9,14 +9,22 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ boost cmake gdal libgeotiff libtiff LASzip ]
> +                ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
>  
> +  cmakeFlags = [
> +    "-DGDAL_CONFIG=${gdal}/bin/gdal-config"
> +  ];
> +
> +  postFixup = ''

`stdenv.lib.optionalString stdenv.isDarwin`
