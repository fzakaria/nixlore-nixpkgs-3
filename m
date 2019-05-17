From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 17 May 2019 16:59:45 +0000
Message-ID: <60646.rc285208738@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280955023@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280955023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r285208738
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -640,14 +635,38 @@ in
> [...]
> +        # User and group
> +        User = cfg.user;
> +        Group = cfg.group;
> +        # Filesystem access
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        PrivateTmp = true;
> +        PrivateDevices = true;

Shouldn't this still work with `PrivateDevices=yes`? https://github.com/systemd/systemd/blob/master/src/core/namespace.c#L734-L736
