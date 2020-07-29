From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Wed, 29 Jul 2020 06:14:17 +0000
Message-ID: <83678.rc462061578@nixpkgs.nixlore.dev>
In-Reply-To: <83678.rc449826735@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.rc449826735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r462061578
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -359,6 +362,28 @@ sub GrubFs {
> [...]
> +        $conf .= "
> +            # Sets theme.
> +            set theme=" . ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/theme/theme.txt
> +            export theme
> +            # Load theme fonts
> +         ";
> +
> +         find( { wanted => sub { # TODO: recursive glob for *.pf2 in theme, rewrite path from $theme/(.*) to $1

Breaks if the .pf2 file is in a subfolder of the theme, since we're referencing it by it's filename, not sub-path
