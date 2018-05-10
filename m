From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Thu, 10 May 2018 03:50:58 +0000
Message-ID: <33686.rc187233771@nixpkgs.nixlore.dev>
In-Reply-To: <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.patch.41e7de42de03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r187233771
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -76,49 +156,136 @@ let
> [...]
> +             normal boot linux configfile loopback chain halt \
> +             efifwsetup efi_gop efi_uga \
> +             ls search search_label search_fs_uuid search_fs_file \
> +             gfxmenu gfxterm gfxterm_background gfxterm_menu test all_video loadenv \
> +             exfat ext2 ntfs btrfs hfsplus udf \
> +             videoinfo png \
> +            "
> +    # Make our own efi program, we can't rely on `grub-install` since it seems to

Why wasn't this a problem before?
