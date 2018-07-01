From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 15:54:35 +0000
Message-ID: <42748.rc199353542@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199353542
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,414 @@ let
> [...]
> +            description = ''
> +              Path to directory of X.509 certificates in PEM format for
> +              trusted parties, where "__policyname__" in the default path is
> +              replaced by the attribute name of this policy. Must be an
> +              absolute path.
> +            '';
> +          };
> +

To get rid of the `__policyname__` thing, use `type = with types; attrsOf (submodule ({ name, ... }: {` in line 354, and add a section here like this:

```nix
config = {
  trustedDir = mkDefault "${cfg.directories.certificates}/${name}/trusted";
  ...
}
```

And remove the defaults declared in the options.
