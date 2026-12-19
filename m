From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-tuwunel: update config names to align with tuwunel 2.* config
Date: Sat, 19 Dec 2026 00:08:51 +0000
Message-ID: <600487.rc4984927044@nixpkgs.nixlore.dev>
In-Reply-To: <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
References: <600487@nixpkgs.nixlore.dev> <600487.patch.56f3f269187e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600487#discussion_r4984927044
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219000851.3kY9r12Dn_HVde-roqZoIA404B3HyLSbGJoEB7Ire-k@z>

> diff --git a/nixos/modules/services/matrix/tuwunel.nix b/nixos/modules/services/matrix/tuwunel.nix
> @@ -10,7 +10,67 @@ let
> [...]
> +      attrsToList renames
> +    );
> +  removeAttrsNested =
> +    paths: attrs:
> +    lib.filterAttrsRecursive (_: v: v != null) (
> +      lib.mapAttrsRecursive (path: value: if builtins.elem path paths then null else value) attrs
> +    );
> +  configFile = format.generate "tuwunel.toml" (removeAttrsNested pathsToRemove cfg.settings);

Part 2 of the other suggestion

```suggestion
  configFile = format.generate "tuwunel.toml" (
    cfg.settings // { global = removeAttrs cfg.settings.global (lib.attrNames renames); }
  );
```
