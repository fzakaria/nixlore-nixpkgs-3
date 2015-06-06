From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Sat, 06 Jun 2015 14:24:22 +0000
Message-ID: <8186.c109583887@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-109583887
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@unjordy Good point about the Rust library exposing a C ABI, I hadn't thought of that use case. I'm hoping that people who create Nix derivations could patch in a `Cargo.lock` themselves at the moment they create the derivation, to make sure that we download dependencies deterministically, but I don't know if `cargo fetch` would use it or if it would just ignore it...

To answer your question, I think that currently there is no easy way to run `cargo update` against the system `rustRegistry` instead of `crates.io`. It would be great if there was some kind of script we could run to make this easy (some kind of `nix-prefetch-cargo` maybe?).

What I currently do instead (for my personal projects) is the following:
1. I run `cargo update` against `crates.io`
2. I update `rustRegistry` locally (and soon afterwards I push it to `nixpkgs`)

As long as I update `rustRegistry` _after_ I run `cargo update`, then the system `rustRegistry` will always have information about the package versions in my `Cargo.lock` files...
I know this is not ideal, but step 2 can be automated and at least, it works for my limited use cases. However, it would be great if we could improve this situation...
