From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Fri, 13 Jul 2018 01:35:08 +0000
Message-ID: <42748.rc202223770@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r202223770
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +91,562 @@ let
> [...]
> +        preStart = ''
> +          # Directories Setup
> +          #   Always ensure home exists with nested conf, logs directories.
> +          mkdir -m 0700 -p ${cfg.directories.home}/{conf,logs}
> 
> -    environment.systemPackages = [ cfg.package ];
> +          #   Create other sub-directories and policy directories that have been left at their default.
> +          ${concatStringsSep "\n" (map (

There's `concatMapStringsSep` :)
