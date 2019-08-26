From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Mon, 26 Aug 2019 00:14:09 +0000
Message-ID: <67466.rc317421394@nixpkgs.nixlore.dev>
In-Reply-To: <67466.rc317419166@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.rc317419166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317421394
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -186,73 +148,170 @@ in {
> [...]
> +        "/share/nautilus-python/extensions"
> +      ];
> +    })
> +
> +    (mkIf serviceCfg.core-shell.enable {
> +      services.colord.enable = mkDefault true;
> +      services.gnome3.glib-networking.enable = true;
> +      services.gnome3.gnome-keyring.enable = true;

Partial translation of https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/master/elements/core/meta-gnome-core-shell.bst#L14

I think they only expressed the need for
```
services.gnome3.evolution-data-server.enable
services.gnome3.gnome-online-accounts.enable
services.gnome3.gnome-online-miners.enable
services.gnome3.tracker-miners.enable
services.gnome3.tracker.enable
``` 
as [core-deps](https://gitlab.gnome.org/GNOME/gnome-build-meta/blob/master/elements/core-deps.bst) of their respective applications. 

I'll promote it.
