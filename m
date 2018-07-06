From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Fri, 06 Jul 2018 18:35:57 +0000
Message-ID: <42748.rc200737330@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc200208687@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc200208687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r200737330
X-GitHub-Login: patternspandemic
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

@Infinisil This appears to be due to my building against a branch made from my local nixos-version (18.03 stable). Looks like these commits made re: highestPrio 4017fdcafdd4a1a2063b74bc46c744c85ffcc22e and 441796cb16e0b97c0ddcf947c6c90d86c1118b3f are found in nixos-unstable, but not 18.03. I will work to build agains unstable instead. I suppose this technique would then not be compatible for backport to 18.03?
