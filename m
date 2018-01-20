From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Sat, 20 Jan 2018 19:20:05 +0000
Message-ID: <34034.rc162790842@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549466@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162790842
X-GitHub-Login: Ralith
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

> I remember submitting a PR to send the comment on stderr and remove the indent as well, not sure why it was reverted.

It wasn't; this PR relies on that. Perhaps the indentation is on stderr too?
