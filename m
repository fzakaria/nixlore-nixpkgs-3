From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 22:28:14 +0000
Message-ID: <42748.rc199363701@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199353278@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199353278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199363701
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

The entire config file, instead of using giant strings to declare the config, you'd use nix values. See [this](https://github.com/Infinisil/nixpkgs/blob/c9ee4f9136dafb767837505edb7491d56c1c0e65/nixos/modules/services/networking/znc/opts.nix#L227-L253) as an example of how assigning default values would look like.
