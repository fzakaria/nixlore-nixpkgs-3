From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 22:11:03 +0000
Message-ID: <71095.rc334299511@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334298554@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334298554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334299511
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -6,6 +6,19 @@ let
> [...]
> +  defaultPinentryFlavour =
> +    if xserverCfg.desktopManager.gnome3.enable then
> +      "gnome3"
> +    else if xserverCfg.desktopManager.lxqt.enable
> +         || xserverCfg.desktopManager.plasma5.enable then
> +      "qt"
> +    else if xserverCfg.xserver.enable then
> +      "gtk2"

So you're fine with keeping the logic like this, or should I change it to pick `gtk2` in the xfce case and fallback to `gnome3` (or `qt`?) in the `xserver` case?
