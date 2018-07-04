From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 04 Jul 2018 03:31:37 +0000
Message-ID: <42748.rc200000529@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199983818@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199983818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r200000529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +89,541 @@ let
> [...]
> +          # Directories Setup
> +          mkdir -m 0700 -p ${toString cfg.directories.home}/{certificates,conf,data,import,logs,plugins}
> 
> -    environment.systemPackages = [ cfg.package ];
> +          # SSL Policies Directory setup
> +          #   Only generate required directories when default certificates and baseDirectory is used.
> +          ${concatStringsSep "\n" (mapAttrsToList (name: value:
> +            if cfg.directories.home + "/certificates/" + name == value.baseDirectory then

filter `builtins.attrValues options.services.neo4j.ssl.policies` based on `(opt: opt.baseDirectory.highestPrio < 1500)`, then an `if` on whether there are any results at all, then a `concatMapStringsSep " "` over `(opt: opt.baseDirectory.value)`.
