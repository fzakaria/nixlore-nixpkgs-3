From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Wed, 29 Aug 2018 15:16:46 +0000
Message-ID: <33686.rc213720691@nixpkgs.nixlore.dev>
In-Reply-To: <33686.rc213713599@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.rc213713599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r213720691
X-GitHub-Login: samueldr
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

`pkgs.grub2_efi`; `grub-mkimage` knows what to do with those.

As for which were chosen? I'd like to confirm, but I think it came from cargo-culting a list of modules from a couple sources, mostly other distro setups; used to bootstrap the process of making this work, otherwise guessing which modules are needed is hard. You're right it probably needs to be reviewed, not only for the FS, but validating others are all useful (not necessarily used), and that no other that can be used are missing.

To see a list of all modules, using nix-index:

```
$ nix-locate -r x86_64.*.mod | grep ^grub2_efi
```
