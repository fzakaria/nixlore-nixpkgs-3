From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 16 Feb 2020 08:22:41 +0000
Message-ID: <75584.rc379884447@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc379870195@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc379870195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r379884447
X-GitHub-Login: danbst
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

@Profpatsch I'd rather vote to move `pkgs/build-support/trivial-builders.nix` to `lib`. Let's leave "pure" lib to `<nix/lib>`, not `<nixpkgs/lib>`.
