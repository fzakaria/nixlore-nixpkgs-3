From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tt-rss: remove deprecated usage of PermissionsStartOnly, specify a group to run service as, and fix local pgsql database creation
Date: Fri, 19 Jul 2019 10:14:01 +0000
Message-ID: <64365.rc305292673@nixpkgs.nixlore.dev>
In-Reply-To: <64365.rc304697217@nixpkgs.nixlore.dev>
References: <64365@nixpkgs.nixlore.dev> <64365.rc304697217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64365#discussion_r305292673
X-GitHub-Login: flokli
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

I meant having this more generic, so that the logic to assemble the cmdline can be used from other modules as well (like the roundcube module).

Currently, this function still uses values from `cfg(.database)`, for which we don't yet have a defined interface - we could move that function into https://github.com/NixOS/nixpkgs/issues/62073 though…

Nothing necessary to do for this PR, but probably still something good to keep in mind.
