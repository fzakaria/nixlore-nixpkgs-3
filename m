From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Fri, 19 Jan 2018 07:06:20 +0000
Message-ID: <34034.rc162549466@nixpkgs.nixlore.dev>
In-Reply-To: <34034.patch.89ff8051f8dc@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.patch.89ff8051f8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162549466
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -48,14 +48,7 @@ in stdenv.mkDerivation (args // {
> [...]
> -    cat >.cargo/config <<-EOF
> -      [source.crates-io]
> -      registry = 'https://github.com/rust-lang/crates.io-index'
> -      replace-with = 'vendored-sources'
> -
> -      [source.vendored-sources]
> -      directory = '$(pwd)/$cargoDepsCopy'
> -    EOF

What does cargo-vendor now generate instead for git-dependencies?
