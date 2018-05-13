From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 13 May 2018 14:52:07 +0000
Message-ID: <33686.rc187803554@nixpkgs.nixlore.dev>
In-Reply-To: <33686.rc187233771@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.rc187233771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r187803554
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

> Is there a reason neither before nor after your PR does the installer use the modules used by NixOS proper to make the menu entries?

I wondered the same thing while porting over the configuration; maybe the others working on this part before know why it doesn't use the modules.

* * *

> I suppose if it did use other shared modules I mentioned above, then we could separate from the mechanism

> On the other hand, you've clearly but a lot of work testing and writing this, and so I feel bad asking you to do a lot more per the above

Don't feel bad, I clearly see why using NixOS modules to implement this change would be better! I probably should look into making the grub modules support themes properly, so that it's possible to use the same theme once installed, and then look into using it for the installer module. This, though, shouldn't stop this from being tested and merged. Support for this through module would build upon the same foundations I guess.
