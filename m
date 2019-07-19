From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tt-rss: remove deprecated usage of PermissionsStartOnly, specify a group to run service as, and fix local pgsql database creation
Date: Fri, 19 Jul 2019 10:16:23 +0000
Message-ID: <64365.rc305293537@nixpkgs.nixlore.dev>
In-Reply-To: <64365.rc304697217@nixpkgs.nixlore.dev>
References: <64365@nixpkgs.nixlore.dev> <64365.rc304697217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64365#discussion_r305293537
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

Ah yes I see what you're saying. I hadn't thought of that. Good idea. I should really get around to #62073 at some point...
