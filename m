From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 15:35:50 +0000
Message-ID: <42748.rc199353098@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199353098
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,414 @@ let
> [...]
>      };
> 
> -    port = mkOption {
> -      description = "Neo4j port to listen for HTTP traffic.";
> -      default = 7474;
> -      type = types.int;
> +    workerCount = mkOption {
> +      type = types.either (types.enum [ "Available Processors" ]) (types.ints.between 1 44738);

I think it would be better to just use `types.nullOr`, `null` signifying all available processors. Also why is this number limited to exactly 44738?
