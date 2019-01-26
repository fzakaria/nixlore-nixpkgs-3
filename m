From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Support 32bit EFI on 64bit platforms
Date: Sat, 26 Jan 2019 17:31:15 +0000
Message-ID: <54625.rc251206433@nixpkgs.nixlore.dev>
In-Reply-To: <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
References: <54625@nixpkgs.nixlore.dev> <54625.patch.e51a8402597b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54625#discussion_r251206433
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -362,7 +362,7 @@ let
>  
>    # Name used by UEFI for architectures.
>    targetArch =
> -    if pkgs.stdenv.isi686 then
> +    if pkgs.stdenv.isi686 || config.boot.loader.force32Bit then

I'm a bit confused, why is this option only used in the installer? This then doesn't seem to have any effect on standard (non-installer) Nix systems.
