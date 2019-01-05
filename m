From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minc2-simple: init at 2018-12-20
Date: Sat, 05 Jan 2019 12:06:44 +0000
Message-ID: <51094.rc245475949@nixpkgs.nixlore.dev>
In-Reply-To: <51094.r189595078@nixpkgs.nixlore.dev>
References: <51094@nixpkgs.nixlore.dev> <51094.r189595078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51094#discussion_r245475949
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libminc/default.nix b/pkgs/development/libraries/libminc/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    nativeBuildInputs = [ cmake ];
> -  buildInputs = [ zlib netcdf nifticlib hdf5 ];
> +  propagatedBuildInputs = [ zlib netcdf nifticlib hdf5 ];

Avoid propagating libraries.
