From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 19:56:04 +0000
Message-ID: <83678.rc463236107@nixpkgs.nixlore.dev>
In-Reply-To: <83678.rc449826735@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.rc449826735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463236107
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

Right, [I see what I did there](https://github.com/NixOS/nixpkgs/blob/82a441d3cfcccce66500e40358a241ed9ccb7c47/nixos/modules/installer/cd-dvd/iso-image.nix#L204-L205).

It's been such a long time I don't remember all that :|

I figure then that this `find` is appropriate, given that AFAICT from superficial searches there is no recursive glob. That's the perl way to do it.
