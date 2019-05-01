From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Wed, 01 May 2019 18:40:18 +0000
Message-ID: <60646.rc280170165@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280165671@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280165671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280170165
X-GitHub-Login: dasJ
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

The state directory is writable. Isn't this exactly what the state directory is for (honest question, I never used the cache)?
Also, if you need a tmpfs filesystem (because performance > persistence), you get a (private) /tmp
