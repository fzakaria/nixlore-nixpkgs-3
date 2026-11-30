From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857414@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857414
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.fepHGpZeCDdRyP4B09xQZcR1aPU5hW53hPyR4i9Q-wA@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +            };
> +
> +            jwt_secret = lib.mkOption {
> +              type = lib.types.nullOr (lib.types.attrsOf lib.types.path);
> +              default = null;
> +              example = {
> +                _secret = "/run/secrets/openlist-jwt";
> +              };

`lib.types.attrsOf lib.types.path` accepts arbitrary keys (like `{ foo = "/bar"; }`) and also allows nix path literals that copy secrets into `/nix/store`. A small submodule using `lib.types.externalPath` is safer (same for `database.password`, and `database.dsn` can accept `lib.types.nullOr (lib.types.either lib.types.str secretType)`):

```nix
  secretType = lib.types.submodule {
    options = {
      _secret = lib.mkOption {
        type = lib.types.externalPath;
        description = "Path to a file containing the secret value.";
      };
    };
  };
```

Also remember to strip `null` values from `jwt_secret`, `database.password`, and `database.dsn` before generating JSON so `mutableConfig = true` doesn't overwrite runtime entries with `null`.
