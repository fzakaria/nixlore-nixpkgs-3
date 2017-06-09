From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Libminc and minc tools fixes
Date: Fri, 09 Jun 2017 22:04:44 +0000
Message-ID: <26032.rc121231369@nixpkgs.nixlore.dev>
In-Reply-To: <26032.patch.00fb4a42d6d6@nixpkgs.nixlore.dev>
References: <26032@nixpkgs.nixlore.dev> <26032.patch.00fb4a42d6d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26032#discussion_r121231369
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libminc/default.nix b/pkgs/development/libraries/libminc/default.nix
> @@ -12,11 +12,10 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ zlib netcdf hdf5 ];
>  
> -  cmakeFlags = [ "-DBUILD_TESTING=${if doCheck then "ON" else "OFF"}"
> +  cmakeFlags = [ "-DLIBMINC_BUILD_SHARED_LIBS=ON"
>                   "-DLIBMINC_MINC1_SUPPORT=ON" ];
>  
>    checkPhase = "ctest";
> -  doCheck = true;

Note that `doCheck` defaults to false, so you're effectively disabling checking here.
