From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Thu, 05 Jul 2018 15:48:43 +0000
Message-ID: <42748.rc200402413@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc200208687@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc200208687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r200402413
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

@Infinisil `highestPrio` doesn't seem to exist on these sets.
```nix
defaultDirectoriesList = builtins.filter (
  dir: (builtins.trace dir dir).highestPrio >= 1500
) (builtins.filter (dir: isOption dir) (builtins.attrValues options.services.neo4j.directories));
```
```
trace: { _type = "option"; declarations = <CODE>; default = <CODE>; definitions = <CODE>; description = "Directory for storing ..."; files = <CODE>; isDefined = <CODE>; loc = <CODE>; options = <CODE>; type = <CODE>; value = <CODE>; }

...
attribute 'highestPrio' missing, at /home/pattern/repos/nixpkgs/nixos/modules/services/databases/neo4j.nix:574:14
```
