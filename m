From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 16 Feb 2020 02:43:54 +0000
Message-ID: <75584.rc379870681@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870195@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r379870681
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

Also thought about this, but I'm not entirely sure what to do, because the `type` part doesn't need `pkgs` and it makes for sense for it to be in `lib`, unlike the `generate` part. However those two parts should be very close together, so splitting them in `pkgs` and `lib` isn't optimal either. I guess putting both in `pkgs.formats.{json,ini,yaml,toml}.{type,generate}` might be the best solution, even though I don't really like it.
