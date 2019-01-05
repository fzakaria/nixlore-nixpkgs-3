From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] uboot: add RockPro64 support, fix Rock64 build, misc related changes
Date: Sat, 05 Jan 2019 05:09:16 +0000
Message-ID: <53170.rc245467374@nixpkgs.nixlore.dev>
In-Reply-To: <53170.rc245466799@nixpkgs.nixlore.dev>
References: <53170@nixpkgs.nixlore.dev> <53170.rc245466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53170#discussion_r245467374
X-GitHub-Login: lopsided98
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

This is in ARM trusted firmware, not U-Boot. The RockPro64 U-Boot build does not currently depend on upstream ATF, because it does not work correctly yet. I added the RK3399 ATF build for future use, which does require an `arm-embedded` compiler for building the firmware for the Cortex M0 microcontroller included in the RK3399 (I think it does power management).
