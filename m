From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Sun, 20 Jan 2019 11:14:58 +0000
Message-ID: <24476.rc249274162@nixpkgs.nixlore.dev>
In-Reply-To: <24476.rc247573400@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.rc247573400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r249274162
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -415,19 +415,39 @@ in
> [...]
> +        ${pkgs.coreutils}/bin/kill -HUP $MAINPID
> +      '';
> +      restartTriggers = [ configFile ];
> +      reloadIfChanged = true;
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir}";
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = "${cfg.package}/bin/nginx -c /run/nginx/config -p ${cfg.stateDir}";

Sounds like a very good idea
