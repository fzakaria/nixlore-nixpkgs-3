From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Mon, 02 Jul 2018 23:13:43 +0000
Message-ID: <42748.rc199645719@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199645719
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,412 @@ let
> [...]
> -      description = "Neo4j port to listen for BOLT traffic.";
> -      default = 7687;
> -      type = types.int;
> +    directories = {
> +      certificates = mkOption {
> +        type = types.path;
> +        default = "${cfg.directories.home}/certificates";
> +        description =''

Nitpick: space missing
