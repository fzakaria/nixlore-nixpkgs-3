From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Mon, 03 Sep 2018 08:24:15 +0000
Message-ID: <45889.rc214609644@nixpkgs.nixlore.dev>
In-Reply-To: <45889.patch.c90de4c48d0d@nixpkgs.nixlore.dev>
References: <45889@nixpkgs.nixlore.dev> <45889.patch.c90de4c48d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889#discussion_r214609644
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -61,14 +68,19 @@ in stdenv.mkDerivation (args // {
> [...]
> -      replace-with = 'vendored-sources'
> -
> -      [source.vendored-sources]
> -      directory = '$(pwd)/$cargoDepsCopy'
> -    EOF
> +  '' + (if useRealVendorConfig then ''
> +      sed "s|directory = \".*\"|directory = \"$(pwd)/$cargoDepsCopy\"|g" \
> +        "$(pwd)/$cargoDepsCopy/.cargo/config" > .cargo/config

Not that someone tried this before and there the idea was to enable it by [default](https://github.com/NixOS/nixpkgs/pull/34034).
I have a better feeling if we only do this on a subset on packages like this pull request does, since the output of `cargo-vendor` can still change in future.

Can you also add a check to read the generated configuration of `cargo-vendor` and emits an error if the it contains git repositories but `useRealVendorConfig` is not enabled?
