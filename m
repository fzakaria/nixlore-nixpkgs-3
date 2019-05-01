From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRock64, ubootRockPro64: make compatible with latest dtc
Date: Wed, 01 May 2019 04:20:29 +0000
Message-ID: <59804.rc280002839@nixpkgs.nixlore.dev>
In-Reply-To: <59804.patch.1cb85dce07da@nixpkgs.nixlore.dev>
References: <59804@nixpkgs.nixlore.dev> <59804.patch.1cb85dce07da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59804#discussion_r280002839
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15644,35 +15644,13 @@ in
> [...]
> -      };
> -    }) buildUBoot;
> -  in {
> -    ubootRock64 = callPackage ../misc/uboot/rock64.nix {
> -      inherit buildUBoot;
> -    };
> +  ubootRock64 = callPackage ../misc/uboot/rock64.nix {
> +    inherit buildUBoot;

Is this necessary? It looks like it should be provided by `callPackage`.
