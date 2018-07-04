From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 04 Jul 2018 00:08:18 +0000
Message-ID: <42748.rc199980579@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199646049@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199646049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199980579
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,412 @@ let
> [...]
> +        description = ''
> +          Neo4j listen address for BOLT traffic.
> +        '';
> +      };
> +
> +      sslPolicy = mkOption {
> +        type = types.str;
> +        default = "legacy";

Added a few assertions.
