From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (Installation media) Bootloader artwork refresh
Date: Sun, 13 May 2018 04:44:56 +0000
Message-ID: <33686.rc187788813@nixpkgs.nixlore.dev>
In-Reply-To: <33686.rc187233771@nixpkgs.nixlore.dev>
References: <33686@nixpkgs.nixlore.dev> <33686.rc187233771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33686#discussion_r187788813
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

> This wouldn't have been an issue with installer/cd-dvd/iso-image.nix before since systemd-boot was used, and not grub.

Oh I see, so it does change the default for the installer, but not NixOS itself as you say. Is there a reason neither before nor after your PR does the installer use the modules used by NixOS proper to make the menu entries?

Overall I think this looks good, but I don't really feel comfortable merging myself because I *never* work on this part of the repo. I'm sure you've gotten similar responses before :(. I suppose if it did use other shared modules I mentioned above, then we could separate from the mechanism (being able to do these different themed bootloaders), from the policy on on *both* user installations and the installer. The mechanism part I could actually review, and then the policy part would be very small.

On the other hand, you've clearly but a lot of work testing and writing this, and so I feel bad asking you to do a lot more per the above. Maybe we can find who worked on this stuff before (@domenkozar? @grahamc?) and get them to review?
