From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Wed, 21 Aug 2019 14:49:52 +0000
Message-ID: <57429.rc316229440@nixpkgs.nixlore.dev>
In-Reply-To: <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r316229440
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -638,17 +652,32 @@ in
> [...]
> +    };
> +
> +    systemd.services.nginx-config-reload = mkIf cfg.enableReload {
> +      wantedBy = [ "nginx.service" ];
> +      restartTriggers = [ configFile ];
> +      script = ''
> +        if ${pkgs.systemd}/bin/systemctl -q is-active nginx.service ; then
> +          ${pkgs.systemd}/bin/systemctl reload nginx.service

This should be `config.systemd.package`, but I think `systemctl` is in `PATH` by default, so it can be just a non-absolute `systemctl`.
