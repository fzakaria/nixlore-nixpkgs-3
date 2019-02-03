From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Sun, 03 Feb 2019 16:30:32 +0000
Message-ID: <51319.rc253309016@nixpkgs.nixlore.dev>
In-Reply-To: <51319.patch.003b42f33241@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.patch.003b42f33241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r253309016
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
> @@ -0,0 +1,70 @@
> [...]
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +
> +      serviceConfig.ExecStart =
> +        let
> +          package = pkgs.dwm-status.override {
> +            enableAlsaUtils = elem "audio" cfg.order;
> +            enableNetwork = elem "network" cfg.order;

Actually, I don't think this is needed, because these two settings are `true` by default. Currently if the user doesn't include them in `order`, dwm-status would be recompiled just to get a version without support for those, even though there would be a version in the cache with support.

So unless this has some deeper meaning behind it, just using `"${pkgs.dwm-status}/bin/dwm-status ..."` should be fine
