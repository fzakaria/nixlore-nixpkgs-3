From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Fri, 20 Mar 2020 07:23:29 +0000
Message-ID: <82342.rc395469377@nixpkgs.nixlore.dev>
In-Reply-To: <82342.rc395426231@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev> <82342.rc395426231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#discussion_r395469377
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/zcash/librustzcash/default.nix b/pkgs/applications/blockchains/zcash/librustzcash/default.nix
> @@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
>  
>    installPhase = ''
>      mkdir -p $out/lib
> -    cp target/release/librustzcash.a $out/lib/
> +    cp $releaseDir/librustzcash.a $out/lib/

I've opened https://github.com/NixOS/nixpkgs/pull/82982 to deal with (most of) these.
