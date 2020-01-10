From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: don't fail on systemd.packages duplicates
Date: Fri, 10 Jan 2020 11:29:03 +0000
Message-ID: <77294.rc365191719@nixpkgs.nixlore.dev>
In-Reply-To: <77294.rc364126281@nixpkgs.nixlore.dev>
References: <77294@nixpkgs.nixlore.dev> <77294.rc364126281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77294#discussion_r365191719
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-lib.nix b/nixos/modules/system/boot/systemd-lib.nix
> @@ -147,7 +147,13 @@ in rec {
>        done
>  
>        # Symlink all units provided listed in systemd.packages.
> -      for i in ${toString cfg.packages}; do
> +      packages="${toString cfg.packages}"

> Wouldn't a built in set type be attrsOf?

Right, I was thinking more like a math set, ie. something like `uniqList`. Agreed that it makes the most UX sense for it to be list.

> When it comes to removing duplicates in bash versus lib.unique, idk.

Yep, I'm fine with both. Doing it through the option's apply with `unique` is clean and will guard against any other uses, but O(n^2) isn't ideal so :man_shrugging:
