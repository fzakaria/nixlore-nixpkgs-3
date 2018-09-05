From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Wed, 05 Sep 2018 10:08:36 +0000
Message-ID: <45889.rc215210057@nixpkgs.nixlore.dev>
In-Reply-To: <45889.rc214609644@nixpkgs.nixlore.dev>
References: <45889@nixpkgs.nixlore.dev> <45889.rc214609644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889#discussion_r215210057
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

I think what could work instead is, having a script with a toml parser (e.x.: python), that reads the cargo config and produces cargo config for the fixed-output derivation. That way we can control the output and can enable this by default.
