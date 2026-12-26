From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix cross compiling
Date: Sat, 26 Dec 2026 22:56:18 +0000
Message-ID: <603495.rc5063266503@nixpkgs.nixlore.dev>
In-Reply-To: <603495.patch.ebf5db3ae275@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev> <603495.patch.ebf5db3ae275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495#discussion_r5063266503
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226225618.O5n2lVM4hAJGqyOrvaETUvidVouBg8hZjjoiQwMrT1o@z>

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -43,6 +43,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    sqlite
> +  ];
> +
> +  # Required when cross compiling because pkg-config-rs can't use PKG_CONFIG_PATH_FOR_BUILD directly:
> +  # https://github.com/rust-lang/pkg-config-rs/issues/139
> +  preConfigure = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    export PKG_CONFIG_PATH_${lib.toLower stdenv.buildPlatform.rust.cargoEnvVarTarget}="$PKG_CONFIG_PATH_FOR_BUILD"
> +  '';

This works too and imo less hacky:

```suggestion
  env.HOST_PKG_CONFIG = "pkg-config";
```
