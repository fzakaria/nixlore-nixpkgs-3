From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rust build-support: enabling cross-compilation of Rust code
Date: Sun, 07 Oct 2018 08:45:21 +0000
Message-ID: <47976.c427636343@nixpkgs.nixlore.dev>
In-Reply-To: <47976@nixpkgs.nixlore.dev>
References: <47976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47976#issuecomment-427636343
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, actually, your commit is about the cargo-based compilation system, which explains better why I hadn't seen it.

This PR is about the other system (the Carnix-based one). The Carnix-based system uses Nix instead of Cargo to do the dependency management. This is really useful, since all the crates are independent derivations, and you don't need to recompile the world every time you change the final crate. As an example, I spent way less time working on Carnix in total than waiting for the server of https://nest.pijul.com  to finish compiling.

The only downside is that the Carnix-based system sometimes lags behind compared to Cargo, since the configuration files of Cargo might change, and no one is currently tracking these changes too closely.

Also, this PR means that the Carnix-based system is now more advanced than the Cargo-based one (and I know it shouldn't make me happy).
