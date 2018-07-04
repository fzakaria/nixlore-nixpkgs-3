From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 04 Jul 2018 00:54:06 +0000
Message-ID: <42748.rc199985210@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199985210
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +89,541 @@ let
> [...]
> -      uid = config.ids.uids.neo4j;
> -      description = "Neo4j daemon user";
> -      home = cfg.dataDir;
> +          # Place the configuration where Neo4j can find it.
> +          ln -fs ${serverConfig} ${toString cfg.directories.home}/conf/neo4j.conf
> +
> +          # Ensure neo4j user ownership
> +          chown -R neo4j ${toString cfg.directories.home}

I think it would be better to remove all `toString` functions from all those directories. How it is now would make `certificates = ./path/to/certs` behave as if you specified `"/absolute/path/to/certs"`, but what one would expect (just from what all other modules do) is that ./path/to/certs gets imported into the store and result in `"/nix/store/<hash>-certs"`. `toString` can still be applied from the user if it's what they need like this.
