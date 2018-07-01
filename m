From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 15:44:27 +0000
Message-ID: <42748.rc199353278@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199353278
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,414 @@ let
> [...]
> +    dbms.jvm.additional=-Djdk.tls.rejectClientInitiatedRenegotiation=true
>      dbms.jvm.additional=-Dunsupported.dbms.udc.source=tarball
> +
> +    # Usage Data Collector
> +    dbms.udc.enabled=${boolToString cfg.udc.enable}
> +
> +    # Extra Configuration
> +    ${cfg.extraServerConfig}

I think this module is a good candidate to convert to a semantic config thing, similar to how I did it in #41467. The idea is to represent the full config as a Nix value, so something like

```nix
services.neo4j.config = {
  dbms.jvm.additional = [
    "-XX:+UseG1GC"
    ...
  ];
  dbms.shell.enabled = true
}
```

Then use a function to convert this to a neo4j readable config file. The advantages are:
- Users can easily override whatever they want instead of being bounded to the given config file
- The config gets a free syntax check
- More modular via NixOS module system, merging of values
- This module gets cleaner, less stringy

I'll gladly help with getting this to work

It's not necessary, but I'm very much in favor of doing this.
