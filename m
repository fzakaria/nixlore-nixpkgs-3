From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 19:25:52 +0000
Message-ID: <83678.rc463220505@nixpkgs.nixlore.dev>
In-Reply-To: <83678.rc449826735@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.rc449826735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463220505
X-GitHub-Login: samueldr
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

~~Alternatively, could we instead leave it to the user to set `font` separately from `theme`?~~ **EDIT: no**

It's not like it's a self-contained theme system anyway, which is why we have this hack.

Having distinct options allows more customization in the end. The user would use `"${pkgs.nixos-grub-theme}/the/font.pf2"` as a value in that instance.

Or am I missing something?
