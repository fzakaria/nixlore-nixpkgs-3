From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 20:57:12 +0000
Message-ID: <42748.rc199361234@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199352790@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199352790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199361234
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -122,18 +508,27 @@ in {
> [...]
> +        # SSL Policies setup
> +        ${concatStringsSep "\n" (map (p: ''
> +          mkdir -m 0700 -p ${toString cfg.directories.home}/certificates/${p}/{revoked,trusted}
> +        '') (builtins.attrNames cfg.ssl.policies))}
> +
> +        # Place the configuration where Neo4j can find it.
> +        ln -fs ${serverConfig} ${toString cfg.directories.home}/conf/neo4j.conf
> +        if [ "$(id -u)" = 0 ]; then chown -R neo4j ${toString cfg.directories.home}; fi

Looks like it. This check is in the existing module, and I hadn't looked closely at it, apart from updating the directory ref.
