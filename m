From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade kernel compiler to GCC 7.
Date: Mon, 29 Jan 2018 19:38:28 +0000
Message-ID: <34385.rc164540793@nixpkgs.nixlore.dev>
In-Reply-To: <34385.rc164436434@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev> <34385.rc164436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385#discussion_r164540793
X-GitHub-Login: clefru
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

Added a comment.
