From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 11 Jul 2018 19:00:23 +0000
Message-ID: <42748.rc201805828@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r201805828
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +89,570 @@ let
> [...]
> +      defaultDirectoriesOptionList = builtins.filter (dir: isOption dir && dir.highestPrio >= 1500) (builtins.attrValues options.services.neo4j.directories);
> +
> +      # Whether directories.certificates was left at its default.
> +      certDirIsDefault = options.services.neo4j.directories.certificates.highestPrio >= 1500;
> 
> -    environment.systemPackages = [ cfg.package ];
> +      # The attr set of configured policies and their options, NOT including option defaults.
> +      policyDefinitions = builtins.head (options.services.neo4j.ssl.policies.definitions);

An incorrect naive solution. To be replaced.
