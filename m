From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 17:16:35 +0000
Message-ID: <71095.rc335604280@nixpkgs.nixlore.dev>
In-Reply-To: <71095.patch.b5bea4ce32a2@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.patch.b5bea4ce32a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r335604280
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -6,6 +6,19 @@ let
> [...]
> +
> +  defaultPinentryFlavor =
> +    if xserverCfg.desktopManager.lxqt.enable
> +    || xserverCfg.desktopManager.plasma5.enable then
> +      "qt"
> +    else if xserverCfg.desktopManager.xfce.enable then
> +      "gtk2"
> +    else if xserverCfg.xserver.enable then

```suggestion
    else if xserverCfg.enable then
```

i was getting
```
error: attribute 'xserver' missing, at nixpkgs/nixos/modules/programs/gnupg.nix:17:13
```
