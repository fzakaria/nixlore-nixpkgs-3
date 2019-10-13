From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Sun, 13 Oct 2019 23:00:51 +0000
Message-ID: <71095.rc334301995@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.b5bea4ce32a2@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.b5bea4ce32a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r334301995
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -6,6 +6,20 @@ let
> [...]
> +  xserverCfg = config.services.xserver;
> +
> +  defaultPinentryFlavor =
> +    if xserverCfg.desktopManager.lxqt.enable
> +    || xserverCfg.desktopManager.plasma5.enable then
> +      "qt"
> +    else if xserverCfg.desktopManager.xfce.enable
> +    || xserverCfg.desktopManager.xfce4-14.enable then

Xfce 4.14 is the first one to support GTK 3, only `xfce` should be here. Although, maybe we should have renamed the option to `xfce4-12` to avoid regressions in the future.
