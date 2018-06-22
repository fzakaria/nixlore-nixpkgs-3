From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Fri, 22 Jun 2018 09:51:26 +0000
Message-ID: <41939.c399388684@nixpkgs.nixlore.dev>
In-Reply-To: <41939@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#issuecomment-399388684
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I've never understood the criterion for which goes in `configuration-common.nix` vs `PostProcess.hs`.

Suppose build *A* is broken due to a missing dependency. If you fix that issue via `configuration-common.nix`, then *A* builds in that particular branch of Nixpkgs from that revision on forward. Users who use `cabal2nix` to set up their own overlays or developments builds, however, will most likely still have the same issue. Users of other branches of Nixpkgs still have the same issue, too, unless you think of cherry-picking the fix everywhere else (which hardly anyone ever does).

Now, contrast to the fix being added to `cabal2nix`: That fixes the build of *A* in `master` the next time our automated `hackag2nix` process runs and the results are merged from `haskell-updates`, which happens every couple of days, on average. So the change arrives in `master` slower than it would if you'd make it in `configuration-common.nix`. On the other hand, that change will fix all `cabal2nix`-generated builds for everyone inside of or outside of Nixpkgs. Users of `callHackage` benefit from it. Every now and then I re-run `hackage2nix` manually in release branches, and then *A* will be fixed in those branches, too. So while `cabal2nix` takes a bit of a detour delivering the fixes to `master`, it delivers the fix to a lot more destinations than `configuration-common.nix` does.

Arguably, almost all overrides in  `configuration-common.nix` should really be moved into `cabal2nix`. We should not fix broken build instructions from `cabal2nix` through some other mechanism -- instead, we should fix `cabal2nix`.

The reason we're not doing that is that it's more work, Nix contributors feel more comfortable hacking Nixpkgs than they feel hacking Haskell code in `cabal2nix`, and last but not least human nature favors instant rewards (fast fixes) over long-term goals (proper fixes that take longer to manifest). So now we have a shit-a-ton of overrides distributed all over the package set that patch up a broken generator, rather than just having a proper generator.

Since that's the reality we live in, I use the following rule of thumb to distinguish between those changes that should go into `cabal2nix` and those that probably should but it's fine if they don't: I ask myself how likely is it that someone would benefit from having that fix in `cabal2nix`? If the patch affects very fundamental packages like `Cabal`, `hspec`, `QuickCheck`, `async`, etc., then we should really be generating proper Nix expressions for those. If the patch affects some crazy ass package that I have never heard about and that seems to have no reverse dependencies on Hackage either, then I think it's fine to take a short cut for convenience because few people will ever build that with Nix outside of Nixpkgs anyway.

A second criteria is whether the overrides in `configuration-common.nix` are (a) expensive to maintain or (b) expensive at run-time. This particular change, for example, traverses the entire Haskell package set to find the names of 4 packages, 3 of which don't need the override to begin with. That code is, basically, a funky way of saying `Cabal_2_2_0_1` without committing to that version number, and this feels wasteful to me. Adding the hook

      ("Cabal >2.2", over (setupDepends . haskell) (Set.union (Set.fromList [bind "self.mtl", bind "self.parsec"])))

to https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L35 accomplishes the same thing without run-time cost, so that seems like the better solution to me.

> > Both of these libraries are core libraries in ghc 8.4.x and beyond, so these additions shouldn't be necessary for that compiler either.
>
> Well, that would be adding a null dep then? Seems harmless enough.

I worry about communicating *intend* to people who may be reading that code. The intention  of that code is to fix `Cabal >2.2` builds with `ghc <8.4` compilers. But that's not what it's saying at all. The next person who looks that that code 1 year from now will have a hard time figuring out what is going on. I'd much prefer the code to do exactly what it intends to do instead of doing something far more general that just happens to achieve the actual result, too. Well, to be honest, most of all I'd prefer that change to go into `cabal2nix`.
