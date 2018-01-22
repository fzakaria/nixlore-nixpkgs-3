From: "alexcrichton" <alexcrichton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Mon, 22 Jan 2018 15:31:09 +0000
Message-ID: <34034.rc162970902@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549167@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162970902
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

Hm I'm not sure I understand, isn't that expected? If a crate depends on git repositories we need to tell cargo where to find them instead, right?
