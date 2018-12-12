From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Wed, 12 Dec 2018 23:14:15 +0000
Message-ID: <51397.rc241220319@nixpkgs.nixlore.dev>
In-Reply-To: <51397.patch.ad27b068d7fe@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.patch.ad27b068d7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r241220319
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

Nit: Maybe this could be something like `biosBootable` or `x86BiosBootable`? It should be possible to build EFI-only x86 images after all.
