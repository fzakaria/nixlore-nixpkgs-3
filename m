From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Fri, 31 Mar 2017 11:53:51 +0000
Message-ID: <24476.rc109143950@nixpkgs.nixlore.dev>
In-Reply-To: <24476.rc109113348@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.rc109113348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r109143950
X-GitHub-Login: fpletz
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

Yeah, the default should be fine. I just wanted to reduce the default time of 10s, because that would be an unnecessary wait. I'll change that.
