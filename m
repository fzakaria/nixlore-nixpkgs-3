From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Thu, 05 Jul 2018 12:39:06 +0000
Message-ID: <42748.rc200335936@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc200208687@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc200208687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r200335936
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +89,567 @@ let
> [...]
> -    };
> +  config =
> +    let
> +      policyNameList = (attrNames cfg.ssl.policies);
> +      validPolicyNameList = ["legacy"] ++ policyNameList;
> +      validPolicyNameString = concatStringsSep ", " validPolicyNameList;
> +
> +      defaultDirectoriesList = builtins.filter (dir: dir.highestPrio >= 1500) (builtins.attrValues options.services.neo4j.directories);

Admittedly this is a bit ugly, but imo that's better than the alternative (explicitly repeating code for all 5 directories)
