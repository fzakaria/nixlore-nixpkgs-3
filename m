From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: introduce --no-merge-sources
Date: Sun, 28 Oct 2018 13:30:35 +0000
Message-ID: <48274.rc228748676@nixpkgs.nixlore.dev>
In-Reply-To: <48274.rc228742267@nixpkgs.nixlore.dev>
References: <48274@nixpkgs.nixlore.dev> <48274.rc228742267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48274#discussion_r228748676
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
> @@ -42,7 +43,12 @@ stdenv.mkDerivation {
>      ${cargoUpdateHook}
>  
>      mkdir -p $out
> -    cargo vendor $out | cargo-vendor-normalise > config
> +    ${if flagNoMergeSources
> +      then ''
> +        cargo vendor --no-merge-sources $out > config

Currently it is incompatible. Is there any reason to believe the formatting details will change, other than that they don't guarantee it won't? Did we actually observe this? It shouldn't be a problem to adapt the script though.
