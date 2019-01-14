From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Mon, 14 Jan 2019 16:57:58 +0000
Message-ID: <24476.rc247573400@nixpkgs.nixlore.dev>
In-Reply-To: <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev> <24476.patch.b12a3d1f5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#discussion_r247573400
X-GitHub-Login: danbst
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

So, `RuntimeDirectory` is removed when service is stopped. This effectively makes impossible to inspect nginx config after `systemctl stop nginx`. I propose to inject config path somehow into systemd unit. For example, as a comment. So it would be possible:
```
$ sudo systemctl stop nginx
$ less $(systemctl cat nginx | grep "#Configuration=" | cut -d= -f2)
```
Main usecase for this was to diagnose why can't it be started, but you also added `nginx -t` call, so this may be no longer of an urgent need.
