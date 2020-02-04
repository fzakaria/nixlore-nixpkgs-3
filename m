From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Tue, 04 Feb 2020 03:45:42 +0000
Message-ID: <78501.rc374461361@nixpkgs.nixlore.dev>
In-Reply-To: <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev> <78501.patch.2115a2037cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#discussion_r374461361
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -54,9 +61,14 @@ let
>    ccForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
>    cxxForHost="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++";
>    releaseDir = "target/${rustTarget}/${buildType}";
> +
> +  # Fetcher implementation choice should not be part of the hash in final
> +  # derivation; only the cargoSha256 input matters.
> +  filteredArgs = builtins.removeAttrs args [ "legacyCargoFetcher" ];

Also added this, which ensures that the default value of `legacyCargoFetcher` does not impact the hash sent to `stdenv.mkDerivation`.  This lets us do the next step (default it to true, opting out all packages via a treewide sed) without causing any hash changes or package rebuilds, including in packages like `cargo` that do use the Rust build platform infra but don't use any fetchers (it inherits its vendor dir from `rustc`).
