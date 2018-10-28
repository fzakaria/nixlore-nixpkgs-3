From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: introduce --no-merge-sources
Date: Sun, 28 Oct 2018 13:30:09 +0000
Message-ID: <48274.rc228748660@nixpkgs.nixlore.dev>
In-Reply-To: <48274.rc228742248@nixpkgs.nixlore.dev>
References: <48274@nixpkgs.nixlore.dev> <48274.rc228742248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48274#discussion_r228748660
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

Afaik there is no good reason to merge the packages into a single source. Probably ~80 packages need to get their hash updated in nixpkgs and out-of-tree uses might break, if we use the flag unconditionally, but we could just run `cargo-vendor` without the flag and if the `duplicate version` error, occurs re-run it with the flag, that way everything should stay the same.
