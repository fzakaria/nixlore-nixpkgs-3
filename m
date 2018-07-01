From: "patternspandemic" <patternspandemic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neo4j: Update module, make compatible with neo4j 3.4
Date: Sun, 01 Jul 2018 22:11:12 +0000
Message-ID: <42748.rc199363221@nixpkgs.nixlore.dev>
In-Reply-To: <42748.rc199353278@nixpkgs.nixlore.dev>
References: <42748@nixpkgs.nixlore.dev> <42748.rc199353278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42748#discussion_r199363221
X-GitHub-Login: patternspandemic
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

> I think this module is a good candidate to convert to a semantic config thing

For the entire module or just the `extraServerConfig` option?
