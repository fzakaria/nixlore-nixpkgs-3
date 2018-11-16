From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: fixing a compilation error in some crates
Date: Fri, 16 Nov 2018 17:02:00 +0000
Message-ID: <50452.c439458904@nixpkgs.nixlore.dev>
In-Reply-To: <50452@nixpkgs.nixlore.dev>
References: <50452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50452#issuecomment-439458904
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation for `NUM_JOBS=1`? Does that impact parallel building?

Rustc is already called with `-j1` by `buildRustCrate`, so this environment variable will not change anything.
When used with cargo, this environment variable means cargo will compile multiple modules of the same crate in parallel. Nix adopts a different strategy, by parallelising only at the crate level (doing otherwise doesn't work).
