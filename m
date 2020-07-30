From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 19:40:02 +0000
Message-ID: <83678.rc463227696@nixpkgs.nixlore.dev>
In-Reply-To: <83678.rc449826735@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.rc449826735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463227696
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

The theme specifies the font, we're just loading it

See ${nixos-grub2-theme}/theme.txt
