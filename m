From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Wed, 29 Aug 2018 14:58:56 +0000
Message-ID: <33686.rc213713599@nixpkgs.nixlore.dev>
In-Reply-To: <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r213713599
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -76,49 +155,167 @@ let
> [...]
> +    mkdir -p $out/EFI/boot/
> +
> +    MODULES="fat iso9660 part_gpt part_msdos \
> +             normal boot linux configfile loopback chain halt \
> +             efifwsetup efi_gop efi_uga \
> +             ls search search_label search_fs_uuid search_fs_file \
> +             gfxmenu gfxterm gfxterm_background gfxterm_menu test all_video loadenv \
> +             exfat ext2 ntfs btrfs hfsplus udf \

where did these various fs modules come from?
