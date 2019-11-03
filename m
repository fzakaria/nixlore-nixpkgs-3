From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraspberrypi: init at 2019-10-22
Date: Sun, 03 Nov 2019 20:23:31 +0000
Message-ID: <72040.rc341870529@nixpkgs.nixlore.dev>
In-Reply-To: <72040.rc341862320@nixpkgs.nixlore.dev>
References: <72040@nixpkgs.nixlore.dev> <72040.rc341862320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72040#discussion_r341870529
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcec/default.nix b/pkgs/development/libraries/libcec/default.nix
> @@ -14,7 +14,11 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ cmake udev libcec_platform ];
>  
> -  cmakeFlags = [ "-DBUILD_SHARED_LIBS=1" ];
> +  cmakeFlags = [ "-DBUILD_SHARED_LIBS=1" ] ++
> +    stdenv.lib.optionals (libraspberrypi != null) [
> +      "-DRPI_INCLUDE_DIR=${libraspberrypi}/include"

Thanks for point this out! For some reason I'd assumed that the raspberry pi libraries didn't follow that standards well, but it turns out they do just fine.
