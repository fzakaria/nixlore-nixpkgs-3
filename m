From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 18:27:21 +0000
Message-ID: <75798.rc361807685@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.a244885c63ad@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.a244885c63ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361807685
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/snappy/default.nix b/pkgs/development/libraries/snappy/default.nix
> @@ -17,7 +17,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" "-DCMAKE_SKIP_BUILD_RPATH=OFF" ];
> +  cmakeFlags = [
> +    "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> +    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"

I wonder if not changing the order of the elements would reduce the number of rebuilds.
