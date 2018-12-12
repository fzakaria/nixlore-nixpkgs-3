From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Wed, 12 Dec 2018 23:30:19 +0000
Message-ID: <51397.rc241224056@nixpkgs.nixlore.dev>
In-Reply-To: <51397.rc241220319@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.rc241220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r241224056
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -344,12 +344,30 @@ let
> [...]
> +      "x86_64"
> +    else if pkgs.stdenv.isAarch64 then
> +      "arm64"
> +    else
> +      throw "Unsupported architecture";
> +
> +  # Syslinux (and isolinux) only supports x86-based architectures.
> +  isx86Compatible = pkgs.stdenv.isi686 || pkgs.stdenv.isx86_64;

Hmm, while you're right for the documented purpose, it's also not right for one feature, whether or not to add the `efi_uga` module for GRUB. I may as well change how it is added by instead checking for the existence of said module; it isn't entirely right either to say it's an x86 thing.
