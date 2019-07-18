From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tt-rss: remove deprecated usage of PermissionsStartOnly, specify a group to run service as, and fix local pgsql database creation
Date: Thu, 18 Jul 2019 16:43:51 +0000
Message-ID: <64365.rc305015350@nixpkgs.nixlore.dev>
In-Reply-To: <64365.rc304697217@nixpkgs.nixlore.dev>
References: <64365@nixpkgs.nixlore.dev> <64365.rc304697217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64365#discussion_r305015350
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
> @@ -562,14 +575,14 @@ let
> [...]
>                      -U ${cfg.database.user} \
>                      ${optionalString (cfg.database.host != null) "-h ${cfg.database.host} --port ${toString dbPort}"} \
>                      -c '${e}' \
>                      ${cfg.database.name}''
>  
>                else if cfg.database.type == "mysql" then ''
> -                  echo '${e}' | ${pkgs.sudo}/bin/sudo -u ${cfg.user} ${config.services.mysql.package}/bin/mysql \
> +                  echo '${e}' | ${config.services.mysql.package}/bin/mysql \

@flokli I'm not sure what you mean by this, as it is already declared as a function:
https://github.com/NixOS/nixpkgs/blob/1cd3b98c3a7e93c95190e4d3fb76cca68cb9e049/nixos/modules/services/web-apps/tt-rss.nix#L574
Can you please clarify?
