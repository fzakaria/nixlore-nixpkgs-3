From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 16 Jul 2018 14:47:03 +0000
Message-ID: <41340.c405272346@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405272346
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I explained to domen on IRC. But let me recap here. https://github.com/NixOS/nixpkgs/commit/469fd8983276d851c19827cd9e78a89dd53a5914 was the source of the issue. It, for compatability purposes only, runs *env* hooks multiple times so incorrectly categorized deps still end up working. This was done based on the `crossConfig` environment variable, a convenient bash-level way to see whether we were cross compiling or not. https://github.com/NixOS/nixpkgs/commit/330ca731e88ec015181c43d92ae8f7c77cf0226a Then removed `crossConfig`, making a new `strictDeps` for this issue.

All this is to say my `strictDeps` PR isn't some sort of band-aid, but a fix of the the original issue. Indeed I wish to write an RFC to just get rid of the `strictDeps` flag by enabling it everywhere.

The final issue is that strictDeps, in its strict deps, breaks some Haskell packages. But, per Cabal's own plan, those packages are deemed broken. It is my opinion then that we should tollerate a higher number of overrides and/or more broken packages than usual, but the build failures are not Nix's fault, but the package's. In practical terms, with by the end of the year Nix and Cabal not building the package for the same easily-fixable reason, the package authors should be compelled to fix their packages so the number of overridden/broken packages should quickly decrease.
