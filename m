From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Mon, 02 Jul 2018 23:20:40 +0000
Message-ID: <42748.rc199646805@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199646805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,412 @@ let
> [...]
> +
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable Neo4j Community Edition.
> +      '';
> +    };

Nixpick: `enable` should be the topmost option. (sidenote: The manual also uses this special ordering rule when building the manual, so you'll always find `enable` options at the top)

Also, you could use `mkEnableOption "Neo4j Community Edition"`
