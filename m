From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Tue, 04 Feb 2020 03:28:11 +0000
Message-ID: <78501.rc374458243@nixpkgs.nixlore.dev>
In-Reply-To: <78501.rc374078308@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.rc374078308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r374458243
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -95,14 +98,13 @@ stdenv.mkDerivation (args // {
>      ''}
>      EOF
>  
> -    unset cargoDepsCopy
>      export RUST_LOG=${logLevel}
> -  '' + stdenv.lib.optionalString verifyCargoDeps ''
> -    if ! diff source/Cargo.lock $cargoDeps/Cargo.lock ; then
> +  '' + stdenv.lib.optionalString (!legacyCargoFetcher) ''

Hmm, I'll ponder it over -- but in the meantime, while looking at this area of the code and while prepping some work for the next step in the mass migration where we set `legacyCargoFetcher = false;` by default, I noticed that this block of code gets entered into even when `cargoSha256 == "unset";`, e.g. building `cargo` itself.  I've updated accordingly to check that we actually have a `cargoSha256` before validating it now.
