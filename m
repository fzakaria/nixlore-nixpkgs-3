From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running tests with buildRustCrate
Date: Mon, 08 Apr 2019 12:58:24 +0000
Message-ID: <59177.c480820843@nixpkgs.nixlore.dev>
In-Reply-To: <59177@nixpkgs.nixlore.dev>
References: <59177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59177#issuecomment-480820843
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm indeed interested in this topic, but I'm afraid I don't have much time to work on it right now.

If you want to implement it, I'd be happy to review. The way to go is to look at what `cargo test` does, and try to mimic that. I might be wrong, but I believe it's just as easy as calling `rustc` just like in the `buildPhase`, but with option `--test`.

Then doc tests can be built and run using `rustdoc`. I would start by editing `pkgs/build-support/rust/buildRustCrate/default.nix`, and testing it on a tiny example crate (just run `carnix generate-nix --src ./. --standalone`, and then `nix-build Cargo.nix`.

I don't think any change needs to be done to Carnix, but don't hesitate to tell me if you need something done in Carnix.
