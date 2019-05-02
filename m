From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 02 May 2019 05:30:44 +0000
Message-ID: <60646.rc280292176@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280246019@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280246019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280292176
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -442,10 +437,10 @@ in
>          ";
>        };
>  
> -      stateDir = mkOption {
> -        default = "/var/spool/nginx";
> +      stateDirName = mkOption {

Systemd only gives me the possibility to name a directory under /usr/lib as state directory. Absolute paths and .. don't work. Using another directory means I'd have to take care about mkdir, chown and chmod myself. This way, systemd does all that for me.
The only tradeoff is that the directory is moved from /var/spool, but /var/lib is the more appropriate location imo. Maybe we can get rid of the logs directory as NixOS's nginx logs errors to stderr and has no access log enabled by default.
