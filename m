From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Fri, 06 Mar 2020 12:09:18 +0000
Message-ID: <75584.rc388868253@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870195@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r388868253
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/settings-formats.nix b/lib/settings-formats.nix
> @@ -0,0 +1,132 @@
> [...]
> +      ]) // {
> +        description = "JSON value";
> +        emptyValue.value = unset;
> +      };
> +    in valueType;
> +
> +    generate = pkgs: name: value: pkgs.runCommandNoCC name {
> +      nativeBuildInputs = [ pkgs.jq ];

The changes in this PR now live under `nixpkgs/pkgs/pkgs-lib`, which is intended for things that would fit into `nixpkgs/lib` but have a dependency on `pkgs`
