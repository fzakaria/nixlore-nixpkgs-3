From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Wed, 11 Jul 2018 18:58:32 +0000
Message-ID: <42748.rc201805238@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199983818@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199983818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r201805238
X-GitHub-Login: patternspandemic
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

@Infinisil
> filter `builtins.attrValues options.services.neo4j.ssl.policies` based on `(opt: opt.baseDirectory.highestPrio < 1500)`

This doesn't work because `options.services.neo4j.ssl.policies` is an option itself, and the `attrValues` of `options.services.neo4j.ssl.policies` are not options as you expected. A trace of the `attrNames` is:
```
[ "_type" "declarations" "default" "definitions" "description" "files" "highestPrio" "isDefined" "loc" "options" "type" "value" ]
```
The `options` attribute of this set sounded promising, but alas is empty.

I attempted to access options of a specific defined policy by first collecting the policy names, which also fails, i.e. `options.services.neo4j.ssl.policies."name"` results is `attribute 'name' missing`, even when the 'name' policy is defined.

The current push incorrectly uses the `definitions` attribute, with the assumption that any option not defined therein must still be at its default. _Incorrectly_ in that it doesn't merge all attrsets in `definitions` before checking for this assumption (_naively chooses the first definition attrset_).

Of course it's Nixos' job to merge these definitions, but I still cannot figure out how/where to access a policy's option attrset.
