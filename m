From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Thu, 13 Dec 2018 00:52:46 +0000
Message-ID: <51397.rc241239469@nixpkgs.nixlore.dev>
In-Reply-To: <51397.rc241220319@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.rc241220319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r241239469
X-GitHub-Login: dezgeg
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

Does attempting to load `efi_uga` cause any problems in practice? IIRC it doesn't since `install-grub.pl` will put it into the final `grub.cfg` anyway on `nixos-rebuild switch` and it has worked with the community box.
