From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 15:59:15 +0000
Message-ID: <71095.rc335565855@nixpkgs.nixlore.dev>
In-Reply-To: <71095.rc334299008@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev> <71095.rc334299008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#discussion_r335565855
X-GitHub-Login: flokli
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

The current state of the PR should do the right thing.
