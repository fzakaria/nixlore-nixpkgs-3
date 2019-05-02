From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 02 May 2019 15:30:06 +0000
Message-ID: <60646.rc280473987@nixpkgs.nixlore.dev>
In-Reply-To: <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280473987
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -45,7 +45,7 @@ let
>    ''));
>  
>    configFile = pkgs.writers.writeNginxConfig "nginx.conf" ''
> -    user ${cfg.user} ${cfg.group};
> +    pid /run/nginx/nginx.pid;

why is the stateDir configurable but the runtimeDir not?
