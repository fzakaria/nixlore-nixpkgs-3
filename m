From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Fri, 31 Mar 2017 08:39:53 +0000
Message-ID: <24476.rc109113348@nixpkgs.nixlore.dev>
In-Reply-To: <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r109113348
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -415,19 +415,39 @@ in
> [...]
> +      reloadIfChanged = true;
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = "${cfg.package}/bin/nginx -c /run/nginx/config -p ${cfg.stateDir}";
>          Restart = "always";
> -        RestartSec = "10s";
> +        RestartSec = "1s";

Any specific reason to wait a whole second and not use the default value?

> RestartSec=¶
Configures the time to sleep before restarting a service (as configured with Restart=). Takes a unit-less value in seconds, or a time span value such as "5min 20s". Defaults to 100ms.
