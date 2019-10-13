From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:12:22 +0000
Message-ID: <71095.rc334299566@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334299008@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334299008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334299566
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -6,6 +6,20 @@ let
> [...]
>    cfg = config.programs.gnupg;
>  
> +  xserverCfg = config.services.xserver;
> +
> +  defaultPinentryFlavour =
> +    if xserverCfg.desktopManager.gnome3.enable
> +    || xserverCfg.desktopManager.pantheon.enable then
> +      "gnome3"

Yep, but we still need it for `xserverCfg.desktopManager.xfce4-14.enable` since that uses gtk3 now. So we need an `||` for it with `gnome3` here.
