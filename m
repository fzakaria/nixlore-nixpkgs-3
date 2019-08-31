From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.0.2 -> 2.5.0
Date: Sat, 31 Aug 2019 10:11:15 +0000
Message-ID: <61347.rc319718869@nixpkgs.nixlore.dev>
In-Reply-To: <61347.rc319583956@nixpkgs.nixlore.dev>
References: <61347@nixpkgs.nixlore.dev> <61347.rc319583956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61347#discussion_r319718869
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -19,7 +19,24 @@ in stdenv.mkDerivation {
>  
>    enableParallelBuilding=true;
>  
> -  # MAGMA's default CMake setup does not care about installation. So we copy files directly.
> +  # we will not build tests as erroring on compilation

You can pass `buildFlags = [ "magma" "magma_sparse" ];`
