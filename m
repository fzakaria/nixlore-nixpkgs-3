From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: don't fail on systemd.packages duplicates
Date: Wed, 08 Jan 2020 14:33:27 +0000
Message-ID: <77294.rc364260012@nixpkgs.nixlore.dev>
In-Reply-To: <77294.rc364126281@nixpkgs.nixlore.dev>
References: <77294@nixpkgs.nixlore.dev> <77294.rc364126281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77294#discussion_r364260012
X-GitHub-Login: worldofpeace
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

Wouldn't a built in set type be `attrsOf`? I think it would be un-intuitive for `systemd.packages` to have to be declared in anything other than a list, and because of `systemPackages`.
On the topic of being O(n^2), there's a deprecated type that is basically this suggestion `uniqList`.

When it comes to removing duplicates in bash versus `lib.unique`,  idk.
