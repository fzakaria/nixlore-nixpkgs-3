From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Mon, 20 Nov 2017 17:59:05 +0000
Message-ID: <31150.rc152065453@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r152065453
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,85 @@ checksum can be then take from the failed build.
> [...]
> +      Finished dev [unoptimized + debuginfo] target(s) in 0.20 secs
> +    $ carnix -o hello.nix --src ./. Cargo.lock
> +    $ nix-build hello.nix
> +
> +Now, the file produced by the call to `carnix`, called `hello.nix`, looks like:
> +
> +```
> +with import <nixpkgs> {};

This is a reminder to update all `with import <nixpkgs>{};` in the docs with the final preamble selected for *carnix*.
