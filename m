From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 22:04:00 +0000
Message-ID: <57429.rc315004319@nixpkgs.nixlore.dev>
In-Reply-To: <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r315004319
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -638,17 +652,34 @@ in
> [...]
> +    systemd.services.nginx-config-reload = mkIf cfg.enableReload {
> +      wantedBy = [ "nginx.service" ];
> +      restartTriggers = [ configFile ];
> +      script = ''
> +        if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
> +          ${pkgs.systemd}/bin/systemctl reload nginx.service
> +        else
> +          true

Btw. you shouldn't need that `true` dummy, because the `if` already prevents `set -e` from interfering.
