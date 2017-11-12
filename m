From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 12 Nov 2017 09:39:44 +0000
Message-ID: <31150.rc150404798@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150404451@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150404451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150404798
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -99,7 +99,9 @@ rec {
>  In particular, note that the argument given as `--src` is copied
>  verbatim to the source.  If we look at a more complicated
>  dependencies, for instance by adding a single line `libc="*"` to our
> -`Cargo.toml`, we get the following `hello.nix`:
> +`Cargo.toml`, we first need to run `cargo build` to update the

no, this might update dependencies, which should not be updated.
