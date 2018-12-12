From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installer: Adds AArch64 UEFI installer support. (Work towards SBBR and EBBR support)
Date: Wed, 12 Dec 2018 23:11:25 +0000
Message-ID: <51397.rc241219720@nixpkgs.nixlore.dev>
In-Reply-To: <51397.patch.ad27b068d7fe@nixpkgs.nixlore.dev>
References: <51397@nixpkgs.nixlore.dev> <51397.patch.ad27b068d7fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51397#discussion_r241219720
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -233,7 +233,7 @@ let
>              "
>      # Make our own efi program, we can't rely on "grub-install" since it seems to
>      # probe for devices, even with --skip-fs-probe.
> -    ${pkgs.grub2_efi}/bin/grub-mkimage -o $out/EFI/boot/${if targetArch == "x64" then "bootx64" else "bootia32"}.efi -p /EFI/boot -O ${if targetArch == "x64" then "x86_64" else "i386"}-efi \
> +    ${pkgs.grub2_efi}/bin/grub-mkimage -o $out/EFI/boot/boot${targetArch}.efi -p /EFI/boot -O ${grubTargetArch}-efi \

`${grubTargetArch}-efi` can be replaced with `pkgs.grub2_efi.grubTarget` I think?
