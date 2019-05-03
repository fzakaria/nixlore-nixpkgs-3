From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 03 May 2019 23:36:50 +0000
Message-ID: <60646.rc280956303@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280956019@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280956019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280956303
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

I usually use socket files in `/var/run` to communicate with services that I am reverse proxying with nginx and I believe this will break this functionality.
