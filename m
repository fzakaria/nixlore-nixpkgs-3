From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Allow version specific dependency renaming + parameter doc
Date: Thu, 09 Apr 2020 22:57:18 +0000
Message-ID: <84179.rc406521495@nixpkgs.nixlore.dev>
In-Reply-To: <84179.rc406206224@nixpkgs.nixlore.dev>
References: <84179@nixpkgs.nixlore.dev> <84179.rc406206224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84179#discussion_r406521495
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -42,11 +42,95 @@ let
> [...]
> +   # Example: [ "-Z debuginfo=2" ]
> +   # Default: []
> +   , extraRustcOpts
> +   # Whether to enable building tests.
> +   # Use true to enable.
> +   # Default: false
> +   , buildTests
> +   # Passed to stenv.mkDerivation.

Thx for catching this.
