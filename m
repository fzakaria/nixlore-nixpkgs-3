From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857420@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857420
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.mygOnY95A6X2R7vaJJk1MlU8epkNctRHwQehlGhmMtg@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +                description = "Database name. Only used when `database.type` is `mysql` or `postgres`.";
> +              };
> +
> +              db_file = lib.mkOption {
> +                type = lib.types.str;
> +                default = "/var/lib/openlist/data.db";
> +                description = "Database location. Only used when `database.type` is `sqlite3`.";
> +              };

Don't hardcode `/var/lib/openlist/data.db`. If `stateDir` is customized, `/var/lib/openlist` won't be writable under `ProtectSystem = "strict"`.

```suggestion
              db_file = lib.mkOption {
                type = lib.types.str;
                default = "${cfg.stateDir}/data.db";
                defaultText = lib.literalExpression ''"''${config.services.openlist.stateDir}/data.db"'';
                description = "Database location. Only used when `database.type` is `sqlite3`.";
              };
```
