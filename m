From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: don't fail on systemd.packages duplicates
Date: Wed, 08 Jan 2020 10:00:10 +0000
Message-ID: <77294.rc364149373@nixpkgs.nixlore.dev>
In-Reply-To: <77294.rc364126281@nixpkgs.nixlore.dev>
References: <77294@nixpkgs.nixlore.dev> <77294.rc364126281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77294#discussion_r364149373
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

`lib.unique` is O(n^2), though not sure if that will realistically cause problems. Otherwise I'd say applying unique to `systemd.packages` would be close to ideal (having a built in set type would be the best though :).
