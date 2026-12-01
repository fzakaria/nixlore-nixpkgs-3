From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Tue, 01 Dec 2026 12:58:41 +0000
Message-ID: <543514.rc4754439100@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4754439100
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201125841.XfVgBtavOXdnhBXnyRS4_--0bcW8c0I0paEhrAWDsY4@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,343 @@
> [...]
> +                defaultText = lib.literalExpression ''"''${config.services.openlist.stateDir}/data.db"'';
> +                description = "Database location. Only used when `database.type` is `sqlite3`.";
> +              };
> +
> +              dsn = lib.mkOption {
> +                type = lib.types.nullOr (lib.types.either lib.types.str secretType);
> +                default = null;
> +                example = "";

nit: give an example, like:

```suggestion
                example = {
                  _secret = "/run/secrets/openlist-db-dsn";
                };
```
