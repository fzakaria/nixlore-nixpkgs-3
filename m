From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Mon, 22 Jan 2018 06:39:38 +0000
Message-ID: <34034.rc162857301@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549167@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162857301
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
> @@ -21,9 +21,8 @@ stdenv.mkDerivation {
>  
>      export CARGO_HOME=$(mktemp -d cargo-home.XXX)
>  
> -    cargo vendor
> -
> -    cp -ar vendor $out
> +    mkdir -p "$out"
> +    cargo vendor "$out/sources" | sed "s|$out|@out@|g" > "$out/config"

The difficulty we're having here is that the cargo config varies according to the contents of the input `Cargo.toml`, and also apparently isn't stable enough to be relied upon, which means Nix has no reliable way to come up with the correct config file. If cargo could instead pick up git dependencies with magic similar to that which it uses for crates.io dependencies, the config file nix supplies could be static (as it is without this PR), and rust packages with git dependencies could be much more easily packaged.
