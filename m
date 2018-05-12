From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sat, 12 May 2018 23:14:13 +0000
Message-ID: <33686.rc187785281@nixpkgs.nixlore.dev>
In-Reply-To: <33686.rc187233771@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.rc187233771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r187785281
X-GitHub-Login: samueldr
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

This wouldn't have been an issue with `installer/cd-dvd/iso-image.nix` before since `systemd-boot` was used, and not grub.

As for elsewhere, there is no use of the `--skip-fs-probe` parameter, and all other uses of `grub-install`, I don't think they're used in the same use case; building a disk image in a sandbox. I remember having to patch grub to find out which instance of the error message (failed to get canonical path of ...) was the one printed in the terminal, and finding out it was from the `grub-probe.c / probe()` function. That is because the path where grub is installed is not on a `/dev/disk/*` device, as far as I could tell.

In the end, it turns out `grub-install` may be an end-user tool, while integrators would prefer working directly with the other tools.
