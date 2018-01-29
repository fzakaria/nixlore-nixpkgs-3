From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade kernel compiler to GCC 7.
Date: Mon, 29 Jan 2018 13:55:02 +0000
Message-ID: <34385.rc164436434@nixpkgs.nixlore.dev>
In-Reply-To: <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev> <34385.patch.f1ffaf589989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385#discussion_r164436434
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13158,7 +13160,9 @@ with pkgs;
>  
>    # A function to build a manually-configured kernel
>    linuxManualConfig = pkgs.buildLinux;
> -  buildLinux = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {});
> +  buildLinux = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {
> +    buildPackages = buildPackages // { stdenv = overrideCC buildPackages.stdenv gcc7; };

Please add a comment here, why gcc7 is required.
This makes it easier to remove this line later, when gcc7 becomes default or is superseded by newer versions.
