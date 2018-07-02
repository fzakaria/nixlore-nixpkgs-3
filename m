From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Mon, 02 Jul 2018 23:15:33 +0000
Message-ID: <42748.rc199646049@nixpkgs.nixlore.dev>
In-Reply-To: <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.patch.d9d920049679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199646049
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
> @@ -36,81 +89,412 @@ let
> [...]
> +        description = ''
> +          Neo4j listen address for BOLT traffic.
> +        '';
> +      };
> +
> +      sslPolicy = mkOption {
> +        type = types.str;
> +        default = "legacy";

What allowed values are there for this? Is it just `"legacy"` and the ones defined in the `policies` option? If so, you could add an assertion that checks this (can't use `types.enum`, because it depends on the users config), something like the following in this modules `config` section:

```nix
let policies = ["legacy"] ++ map (p: p.name) cfg.policies; in
...
assertions = [{
  assertion = elem cfg.bolt.sslPolicy policies;
  message = "Invalid `services.neo4j.bolt.sslPolicy`, valid ones are: ...";
}]
```

Although, this might not work 100% reliably because of the `extraConfig` option (since if policies can be declared there, this module won't know about them).

The same for the other options that use policies.
