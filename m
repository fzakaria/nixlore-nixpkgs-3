From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Fri, 19 Jan 2018 17:55:25 +0000
Message-ID: <34034.rc162689702@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549167@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162689702
X-GitHub-Login: bachp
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

We should probably ask @alexcrichton if we can agree on some kind of stable interface here.

Another possibility is to not include the content of config in the checksum but only the result of the final fetch. Not sure how this could be achived tough.
