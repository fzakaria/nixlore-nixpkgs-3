From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.0.2 -> 2.5.0
Date: Sat, 31 Aug 2019 10:01:12 +0000
Message-ID: <61347.rc319718585@nixpkgs.nixlore.dev>
In-Reply-To: <61347.rc319583956@nixpkgs.nixlore.dev>
References: <61347@nixpkgs.nixlore.dev> <61347.rc319583956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61347#discussion_r319718585
X-GitHub-Login: tbenst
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

We need to run “make magma” and then run make for sparse. Let me know if I missed a more elegant way to do this? I don’t believe the makeflags options are sufficient as we need to run two separate make commands
