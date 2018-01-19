From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Fri, 19 Jan 2018 22:53:41 +0000
Message-ID: <34034.rc162751831@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549167@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162751831
X-GitHub-Login: Mic92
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

Can we replicate the output ourself instead? I don't want to updated all our checksum on every update of `cargo-vendor`
