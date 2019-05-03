From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 03 May 2019 23:34:38 +0000
Message-ID: <60646.rc280956019@nixpkgs.nixlore.dev>
In-Reply-To: <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280956019
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -640,14 +635,38 @@ in
> [...]
>          Restart = "always";
>          RestartSec = "10s";
>          StartLimitInterval = "1min";
> +        # User and group
> +        User = cfg.user;
> +        Group = cfg.group;
> +        # Filesystem access
> +        ProtectSystem = "strict";

This will break existing cache setups, including mine. I keep my cache in a folder under `/var/cache` (for no particular technical reason, but because it seemed like the proper place). One solution is to set `CacheDirectory="nginx"` and make users either place their caches in `/var/cache/nginx` or add another `CacheDirectory` to the service themselves. That seems better than putting caches in the state directory.
