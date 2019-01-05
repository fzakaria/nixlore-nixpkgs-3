From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Sat, 05 Jan 2019 04:38:34 +0000
Message-ID: <53170.rc245466799@nixpkgs.nixlore.dev>
In-Reply-To: <53170.patch.7edd0389e142@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev> <53170.patch.7edd0389e142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#discussion_r245466799
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
> @@ -17,11 +17,13 @@ let
> [...]
> -      sha256 = "1gm0bn2llzfzz9bfsz11fhwxj5lxvyrq7bc13fjj033nljzxn7k8";
> +      sha256 = "087pkwa6slxff0aiz3v42gww007nww97bl1p96fvvs7rr1y14gjx";
>      };
>  
>      depsBuildBuild = [ buildPackages.stdenv.cc ];
>  
> +    nativeBuildInputs = [ pkgsCross.arm-embedded.stdenv.cc ];
> +

This is probably uneeded; `depsBuildBuild` already define a proper compiler.

I have verified, after removing the added `nativeBuildInput` that it builds for `ubootRockPro64` and that it builds and boots for `ubootRockPro64`.
```
nix-build -I nixpkgs=$PWD -E 'let plat = (import <nixpkgs> {}).pkgsCross.aarch64-multiplatform; in plat.ubootSopine'
```
Works fine on-device.

(Don't forget the `pkgsCross` up top.)
