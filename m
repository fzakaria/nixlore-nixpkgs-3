From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Fri, 13 Jul 2018 01:38:22 +0000
Message-ID: <42748.rc202224113@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r202224113
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,114 +91,562 @@ let
> [...]
> +    let
> +      # Assertion helpers
> +      policyNameList = attrNames cfg.ssl.policies;
> +      validPolicyNameList = [ "legacy" ] ++ policyNameList;
> +      validPolicyNameString = concatStringsSep ", " validPolicyNameList;
> +
> +      # Capture various directories left at their default so they can be created.
> +      defaultDirectoriesToCreate = (map (opt: opt.value) (filter isDefaultPathOption (attrValues options.services.neo4j.directories)));

The outer pair of parens can be removed
