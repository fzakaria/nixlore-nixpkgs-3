From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix cross compiling
Date: Sun, 27 Dec 2026 05:04:03 +0000
Message-ID: <603495.rc5064597241@nixpkgs.nixlore.dev>
In-Reply-To: <603495.rc5063266503@nixpkgs.nixlore.dev>
References: <603495@nixpkgs.nixlore.dev> <603495.rc5063266503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603495#discussion_r5064597241
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Thanks! Updated!
