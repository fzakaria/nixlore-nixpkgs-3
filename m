From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fully static Haskell executables - overview issue
Date: Thu, 19 Jul 2018 01:29:07 +0000
Message-ID: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**If you just want to build static Haskell executables right now, follow [these instructions](https://github.com/nh2/static-haskell-nix).**

This issue collects/links all issues and ongoing work to make fully-static building of Haskell executables an excellently-working feature in nixpkgs.

I will update here regularly the progress we are making, and sub-goals we encounter on the way that need to be fulfilled to tick off the parent goal.

Obviously contributions to this list are welcome.

* [ ] **Fully static builds of Haskell exes should be trivial** (end goal)
  * [ ] Document in the nixpkgs manual how to make fully static Haskell builds
  * [x] Building `stack` based projects with their own `resolver` should be really easy
    * Done since https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-495035217
    * [x] A minimal `stack` based example should be added ([here](https://github.com/nh2/static-haskell-nix/tree/b06f8979bfaa27dc4ce76cbeaa393e0c28b5baef/static-stack2nix-builder-example))
  * [x] ~All~ Most Haskell executables in nixpkgs succeed to build statically
    * This is being worked on in the `survey` directory of https://github.com/nh2/static-haskell-nix
    * [x] Build as many static Haskell executables from nixpkgs as possible
      * [x] Build [nix expression that can find and build all Haskell executables in ~nixpkgs~ Stackage](https://github.com/nh2/static-haskell-nix/blob/09d0eaa605111ea516dfaa0e7341a71ff1a63042/survey/default.nix#L257-L259)
        * [x] Build [parser for `configuration-hackage2nix.yaml`](https://github.com/nh2/static-haskell-nix/blob/09d0eaa605111ea516dfaa0e7341a71ff1a63042/survey/default.nix#L47-L124) to be able to filter for Stackage packages (thanks @domenkozar for the tip)
      * We are restricting ourselves executables on Stackage here because we know those should build.
    * [x] Some specific large Haskell projects succeed to build statically
      * [x] `stack`
        * [x] [`stack` builds with `crossSystem = { config = "x86_64-unknown-linux-musl"; };`](https://github.com/nh2/static-haskell-nix/tree/627a8c5f86719531e1b1237aec4f5f85982cbd6c/static-stack)
        * [x] `stack` builds with `pkgsMusl`
        * [x] `stack` builds with its own Stackage snapshot via `stack2nix`
        * [x] The `stack` 1.9 official release uses this toolchain for its static build
      * [x] [`intray-web-server`](https://github.com/NorfairKing/intray) (which includes, amongst others, `servant`) (CC @NorfairKing)
        * got that to work in [this non-master commit](https://github.com/nh2/static-haskell-nix/blob/a0f767252490430fd6ff5924a438fd18fa0f4274/survey/default.nix#L28)
      * [x] [`dhall`](https://github.com/dhall-lang/dhall-haskell) (CC @Gabriel439)
      * [x] [`cachix`](https://github.com/cachix/cachix) (CC @domenkozar)
      * [x] `xmonad`
        * compiles with [this hack](https://github.com/nh2/static-haskell-nix/commit/b766284b83945bea3ce4468fa3686419ded6a1e0) but doesn't seem run, at least not on Ubuntu 16.04, due to `libgmp.so.3` error
         * `libgmp` error is gone since https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-495035217
      * [x] `pandoc` (CC @jgm)
          * [working](https://github.com/nh2/static-haskell-nix/blob/master/survey/default.nix#L335) but this [`hslua` test case segfault](https://github.com/hslua/hslua/issues/67) might mean some functionality will crash
            * a workaround [appears available](https://github.com/hslua/hslua/issues/67#issuecomment-475497466) by increasing musl's small-by-default stack size
      * [x] `darcs`
        * This one was a bit [tougher](https://github.com/nh2/static-haskell-nix/blob/ac012a43a230a1a492045946140edfb66c29a953/survey/default.nix#L256-L284) because it requires system dependencies like `libcurl` which itself has [many dependencies](https://github.com/nh2/static-haskell-nix/blob/ac012a43a230a1a492045946140edfb66c29a953/survey/default.nix#L183-L219), and had to [fix](https://github.com/haskell/cabal/pull/5451) a cabal [issue](https://github.com/haskell/cabal/issues/4925) for it, but it's [working](https://github.com/nh2/static-haskell-nix/blob/ac012a43a230a1a492045946140edfb66c29a953/survey/default.nix#L334) now.
      * [x] [`aura`](https://github.com/aurapm/aura)
  * [x] `static-haskell-nix` CI build that tracks nixpkgs `master` to find breakage early ([done](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-549179516))
  * [ ] Hydra CI builds all Haskell executables in nixpkgs statically
    * [ ] Ensure that Hydra doesn't build (and thus redistribute) static binaries that are weaker than LGPL from dependencies that are LGPL or stronger; see [here](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406139867) for the plan
  * [X] [`crossSystem = { config = "x86_64-unknown-linux-musl"; };` support is working](https://github.com/NixOS/nixpkgs/pull/37598) (done by @dtzWill)
  * [x] [`pkgsMusl` support has landed in nixpkgs master](https://github.com/NixOS/nixpkgs/pull/43369) (done by @dtzWill)
  * [x] A fix for the duplication of linker flags issue is available in `master`
    * For Haskell packages with many dependencies, this issue creates [`Argument list too long`](https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-406113490) when linking
    * [x] [A workaround](https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-405782328) (by @angerman) is available (cherry-pickable from [here](https://github.com/NixOS/nixpkgs/pull/43713)) but it will require a GHC rebuild and is unlikely to get merged
  * [x] The `Cabal` [`--enable-executable-static`](https://github.com/haskell/cabal/pull/5446) feature is available in nixpkgs
    * This makes it possible to enable static building without having to change the cabal file; so we can pass this for a view into `haskellPackages` where all exes are statically linked
    * [x] a `Cabal` release is available that includes it
      * [x] the [upstream PR](https://github.com/haskell/cabal/pull/5446) has been merged
  * [x] The `Cabal` [`--ld-option` GHC passthrough](https://github.com/haskell/cabal/pull/5451) feature is available in nixpkgs
    * This makes it possible to pass static-linking related linker options (such as linking in `.a` files) only at the linker stage
    * [x] a `Cabal` release is available that includes it
      * [x] the [upstream PR](https://github.com/haskell/cabal/pull/5451) has been merged
  * [x] All key non-Haskell dependencies provide static libraries (`.a` files)
    * [x] `ncurses`
      * [x] [The ncurses `.a` and `tinfo` fix has been merged to `staging`](https://github.com/NixOS/nixpkgs/pull/43524) (done by (@shlevy)
      * [x] The ncurses `.a` and `tinfo` fix has been merged to `master` (this is a mass-rebuild PR) ([merged](https://github.com/NixOS/nixpkgs/pull/43524))
      * [This patch](https://github.com/NixOS/nixpkgs/commit/54a663a519f622f19424295edb55d01686261bb4) (part of [this PR](https://github.com/NixOS/nixpkgs/pull/43497) by @dtzWill) can be used as a cherry-pickable workaround until the fix in `staging` has landed in `master` (only `.a` fix, not `tinfo` part, because it's not a mass-rebuild PR
  * `pkgsStatic` - a fully static overlay
    * [x] Wait for https://github.com/NixOS/nixpkgs/pull/48803 to add `pkgsStatic` to nixpkgs `master` (@matthewbauer)
    * [x] Move [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix/) on top of it (move system dependency overrides that add static libs there)
      * Since https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-493712831 `pkgsStatic` can be used as a base.
    * [ ] Make nixpkgs overlay to include archive files that's not `pkgsStatic` (https://github.com/NixOS/nixpkgs/issues/61575), then drop commit `pkgsStatic: Don't disable .so files.` from forked nixpkgs
    * [ ] Merge all of @nh2's nixpkgs fork's commits to nixpkgs `master`
      * [ ] https://github.com/NixOS/nixpkgs/pull/61552
      * [x] https://github.com/NixOS/nixpkgs/pull/61471
      * [x] ~https://github.com/NixOS/nixpkgs/pull/66416~
      * [x] ~https://github.com/NixOS/nixpkgs/pull/66417~
      * [x] https://github.com/NixOS/nixpkgs/pull/66486
      * [x] https://github.com/NixOS/nixpkgs/pull/66490
      * [x] https://github.com/NixOS/nixpkgs/pull/66503
      * [x] https://github.com/NixOS/nixpkgs/pull/66506
      * [x] https://github.com/NixOS/nixpkgs/pull/66759
    * [ ] Move [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix/)'s Haskell functionality over as well
  * [x] [Investigate](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-478637451) whether GCC's `-ffunction-sections` can make final executables even smaller ([results](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-479731331))
  * [x] #129305
    * [x] Buy a dedicated CI server from it ([done](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-511087235)).
  * [ ] Licensing topics
    * [ ] Add functionality that allows filtering out (L)GPL packages in static linking
    * [x] Add functionality that allows building with `integer-simple` instead of `integer-gmp`, as `libgmp` is the biggest LGPL dependency of all Haskell programs (see [here](https://github.com/nh2/static-haskell-nix/commit/d4374af85f7c7d96ba6a04555d17b07036a248f8))
    * [ ] Wait for [`integer-openssl`](https://github.com/ch1bo/integer-openssl) to be ready for use (CC @ch1bo)
      * [ ] Add a flag to use it easily

## Why is static linking desirable?

Static linking means your executable depends on as few things running on the target system as possible.

For Linux, it means that an executable you build will **work on _any_ Linux distribution**, with essentially infinite forwards-compatibility (because Linux in general does not change its system call interface).

Statically linked executables **do not depend on the target system's `libc`**.

Statically linked executable are incredibly **easy to deploy** (many Go executables are statically linked, which gave them the reputation of being easy to deploy in the devops world).

Statically linked executables can **start faster** than dynamically linked ones where dynamic linking has to be performed at startup (of course the startup time depends on the number of libraries to link and the amount of symbols contained within).

Statically linked executables are **smaller** ([up to 4x in our mesurements](https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404988584)), mostly because GHC's `-split-sections` has way more effects with them (for unknown reason for now).

## Who is working on or contributing to this

Feel free to add yourself!

* @nh2 
* @dtzWill
* @Ericson2314
* @matthewbauer
* @angerman
* @cleverca22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43795
