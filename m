From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 20:54:42 +0000
Message-ID: <42748.rc199361182@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199353098@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199353098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199361182
X-GitHub-Login: patternspandemic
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

This is the valid range of values for the option as described by the [configuration setting](https://neo4j.com/docs/operations-manual/3.4/reference/configuration-settings/#config_dbms.threads.worker_count). I chose an enum to make it easy to understand what the actual Neo4j config setting defaults to. Using `nullOr` with mention of what the `null` means in the docstring works too, I just thought using the enum would be a more direct way of saying so.
