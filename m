From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pijul: 0.8 -> 0.10
Date: Mon, 14 May 2018 14:12:44 +0000
Message-ID: <39317.c388831447@nixpkgs.nixlore.dev>
In-Reply-To: <39317@nixpkgs.nixlore.dev>
References: <39317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39317#issuecomment-388831447
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: Yes, a change of feature requires a recompilation, but my guess is that if a crate is included in nixkgs, then its dependencies will be compiled too, and might be included in a channel, which would make it much faster to compile Rust code on Nix than on any other platform (except during development, where incremental compilation by `rustc`, and the fact that Cargo needs to do less than Nix, make it faster).

I just pushed a patch to https://nest.pijul.com/pmeunier/carnix which splits the output into two parts, a common one describing the crates and their dependencies (without specific versions, sort of a relaxed `Cargo.toml`), and another (pretty small) one that sets the actual versions of everything (doing part of the job of a `Cargo.lock`).

This is not ready yet, because the generated code contains a giant attrset with all the crates used in the compilation, and they still reference each other.
