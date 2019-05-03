From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 03 May 2019 11:31:03 +0000
Message-ID: <60646.rc280741100@nixpkgs.nixlore.dev>
In-Reply-To: <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280741100
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -640,14 +635,38 @@ in
> [...]
>          RestartSec = "10s";
>          StartLimitInterval = "1min";
> +        # User and group
> +        User = cfg.user;
> +        Group = cfg.group;
> +        # Filesystem access
> +        ProtectSystem = "strict";
> +        ProtectHome = true;

What impact will this have on things like mod_userdir? Will this break any `nginx` modules?
