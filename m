From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Tue, 29 Dec 2026 20:27:15 +0000
Message-ID: <608140.c8198864517@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8198864517
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229202715.svDZmPx0dwmRBeTnbajM_1d5c63vT2FeT3ojzIe6GgY@z>

I'd like to improve my understanding of the issue; I think I need to review the nix-based rust build process. If you don't have time or interest in answering these I'll continue to explore on my own, but just in case you do...

> That's probably a false observation - you need to test the build of taskwarrior from nixpkgs, with nix, and with the rust toolchain you wish to test with. That test seems to not use the Nix sandbox, which disallows Internet connection during build.

The issue seems to stem from the upstream change in which `cargo install` now follows a committed lockfile (as if `--locked` had been specified, which is now a no-op). I thought demonstrating a broken upstream build with a >1.100 rust toolchain might demonstrate the same issue and thereby facilitate creating an upstream issue (since upstream is not using nix).

I'm also confused at your comment:
> Since Cargo 1.100, `cargo install` resolves against the `Cargo.lock` packaged
> inside the crate, and `--locked` no longer disables that

Are you saying that `--locked` used to *disable* resolving with the included lockfile?

I think my misunderstanding might hinge on the nix + cargo dependency vendoring process (does this create our own lockfile?). So much to learn.

I'll follow your other issue as well: https://github.com/rust-lang/cargo/issues/17998
