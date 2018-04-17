From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grass: Compile with libLAS
Date: Tue, 17 Apr 2018 08:29:29 +0000
Message-ID: <39027.rc181991591@nixpkgs.nixlore.dev>
In-Reply-To: <39027.rc181956894@nixpkgs.nixlore.dev>
References: <39027@nixpkgs.nixlore.dev> <39027.rc181956894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39027#discussion_r181991591
X-GitHub-Login: mpickering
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

Fixed.
