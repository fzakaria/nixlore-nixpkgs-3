From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grsecurity: add support for proprietary nvidia video driver
Date: Thu, 27 Apr 2017 19:50:50 +0000
Message-ID: <25276.rc113786919@nixpkgs.nixlore.dev>
In-Reply-To: <25276.patch.a3e9bc1c6d23@nixpkgs.nixlore.dev>
References: <25276@nixpkgs.nixlore.dev> <25276.patch.a3e9bc1c6d23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25276#discussion_r113786919
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11915,7 +11915,18 @@ with pkgs;
>  
>    linuxPackages_grsec_nixos =
>      recurseIntoAttrs (linuxPackagesFor linux_grsec_nixos);
> -
> +    
> +  # Grsecurity kernel for proprietary nvidia driver
> +  linux_grsec_nvidia = linux_grsec_nixos.override (old: {

I believe this mixes `override` and `overrideAttrs`; the former affects the parameters passed to the original expression; the latter affects the inner `mkDerivation` call. With `override` you typically pass a plain record parameter.
