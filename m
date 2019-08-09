From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 09 Aug 2019 16:07:17 +0000
Message-ID: <43795.c519975549@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-519975549
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jkachmar Moving `static-haskell-nix` functionality into `nixpkgs` was already possible before, but carrying the cabal patches downstream is a big maintenance burden that I didn't want to introduce onto nixpkgs without knowing they'd eventually be merged.

The patches being in Cabal 3.0 will make our life easier only with GHC 8.8, yes. For builds using that, all the hackery related to `fixedCabal` (search for that string in [`survey`](https://github.com/nh2/static-haskell-nix/blob/9a3e919a91e98a66e749a8aa9bdd2c353f210e57/survey/default.nix#L404)) becomes unnecessary. The problem here so far was that your project can depend on Cabal in many ways (via GHC, via direct dependencies, via indirect dependencies, via a `Setup.hs`-dependency, via indirect `Setup.hs` dependencies, and so on), and each of them would have some quirks that eventually it'd pick some unpatched Cabal and complain about `--enable-executable-static` not existing (first patch), or linker flags not being passed (second patch). With GHC 8.8. based package sets, those things are upstream so they are supported via all those ways and no sophisticated Cabal patchery is necessary.

I still want to support versions of GHC older than 8.8 when moving `static-haskell-nix` functionality into `nixpkgs`, but at least now _new_ GHCs aren't a moving target.

**My plan to move forward with moving `static-haskell-nix` into `nixpkgs` is as follows:**

1. Ensure that all patches in my nixpkgs fork that `static-haskell-nix` uses are upstreamed, so that `static-haskell-nix` uses nixpkgs `master`.
2. Add some CI functionality that tracks nixpkgs `master` (as opposed to using a pinned commit), so that we immediately know when `master` breaks some static functionality.
3. Do #61575 in nixpkgs (the overlay with both `.so` and `.a` files)
4. Move all contents of [`survey`](https://github.com/nh2/static-haskell-nix/blob/9a3e919a91e98a66e749a8aa9bdd2c353f210e57/survey/default.nix)) into nixpkgs.

Especially (2) is something I'd like some help with.
