From: "alexcrichton" <alexcrichton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Fri, 19 Jan 2018 19:37:56 +0000
Message-ID: <34034.rc162713377@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549167@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162713377
X-GitHub-Login: alexcrichton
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

The exact output to stdout probably isn't the most stable across versions of `cargo-vendor` but the output to the `vendor` directory should be deterministic.
