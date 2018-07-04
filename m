From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 04 Jul 2018 00:36:03 +0000
Message-ID: <42748.rc199983496@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199983496
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +89,541 @@ let
> [...]
> +          User = "neo4j";
> +          PermissionsStartOnly = true;
> +          LimitNOFILE = 40000;
> +        };
> +
> +        preStart = ''
> +          # Directories Setup
> +          mkdir -m 0700 -p ${toString cfg.directories.home}/{certificates,conf,data,import,logs,plugins}

This needs to be adjusted to the options for the certificate, data, import and plugins paths. Probably just not creating those when they're not the default values.

A neat way of knowing whether the default value is used (without having to do string comparison) is to add `options` to the argument list at the top, then checking `options.services.neo4j.directories.certificates.highestPrio >= 1500`. This value `1500` comes from https://github.com/NixOS/nixpkgs/blob/f682ff93a2778f101d93b68c97278f902523758a/lib/modules.nix#L496 which is used for the `default` attribute in option declarations.

A filter for that over `builtins.attrValues options.services.neo4j.directories` should then get you a list of directories to create. (use `.value` to get the value of an option, `config.some.option == options.some.option.value`)
