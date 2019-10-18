From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polysemy-plugin: Make plugin available to doctest
Date: Fri, 18 Oct 2019 00:15:48 +0000
Message-ID: <71164.c543420725@nixpkgs.nixlore.dev>
In-Reply-To: <71164@nixpkgs.nixlore.dev>
References: <71164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71164#issuecomment-543420725
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sevanspowell I think you diagnosed this problem correctly.

The doctests are being run in an environment that doesn't necessarily know about all of the other targets from the `.cabal` file.

This is actually a pretty big problem when running `doctest` tests.  All the common Haskell build tools run tests in slightly different environments (with slightly different package databases available).  This includes `stack < 2.0`, `stack > 2.0`, `cabal test`, `cabal new-test`, the default Haskell builder in nixpkgs, and `haskell.nix`.

This means that if you use plain doctests, you often have problems when building with different build tools.  In nixpkgs, you can find a lot of Haskell packages where the tests are disabled purely because the doctests aren't working well.

The only "correct" solution is to use a wrapper around `doctest` that uses a setup hook to figure out which Haskell packages need to be exposed to the `doctest` executable:

http://hackage.haskell.org/package/cabal-doctest

Another possible solution is just to add the packages needed by `doctest` to the `build-depends` section of the `test` target that defines the doctests, and hope that `cabal`/`stack` decides to run `doctest` in a way where it can see the additional packages you added.  (Although now that I look at the .cabal file for `polysemy-plugin`, I can see that it is already setup like this.  The other weird thing is that I've never seen doctest used to test comments in the test files, instead of the actual source files for the library.)

This isn't _really_ correct though, since the doctest test target in the cabal file normally doesn't actually need a `build-depend` on the packages that are being used in the doctests.  It should instead have a `runtime-depend`.  However, `.cabal` files don't have a way of specifying runtime dependencies for the test targets.  This is why `cabal-doctest` is necessary.

--------------------------------------------------------------------------

Of course, the easiest solution is just to disable the tests for polysemy-plugin when building in nixpkgs.

Also, I should say that I don't have any experience using GHC plugins, so it is possible that GHC plugins require some other work-arounds when using doctests.
