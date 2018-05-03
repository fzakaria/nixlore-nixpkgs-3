From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Thu, 03 May 2018 19:49:37 +0000
Message-ID: <39646.c386415123@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-386415123
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

> There are other considerations than just build times.

First of all, my intention has always been to optimize our Haskell infra towards the needs of Haskell devs over the non-dev consumer of binaries written in Haskell, where those needs conflict. Given who uses Nix, and who does the most builds, that seems very reasonable. [Yes, as a professional Haskell dev, I might be biased.] Given that, build times and incrementalism is *the* overriding concern over just about everything else. Debug cycles are currently quite bad, which is why we get things like https://www.tweag.io/posts/2018-03-15-bazel-nix.html, etc. It's very important that we improve this as much as possible.

> The sheer number of .drv files and store paths we'd create if every single component of a Cabal file lived in its own derivation takes quite a toll on the file system.

Given the number of files per component either way, this is a low coefficient O(n), is it not? Moreover, given that overriding need for shorter debug cycles, I'm inclined to quite liberally trade space for time.

> When haskell-ng was originally implemented, we had a setup where builds used a `ghcWithPackages` derivation to set up their build environment, and ended up not using that approach because it was expensive.

In which way? My guess is the symlink trees, if it's even something that registers at all 4 years later. That's not needed for per-component.

> Another consideration is the clarity of the error messages.

Keep in mind that Cabal has changed a lot in the past 1-2 years to be more oriented towards components over packages. This is one thing cabal-install and stack people agree on.

> This means that a `Setup.hs` build for `foo` should be labelled `foo-setup` (or something like that), because otherwise someone looking at a log of a failed build will have no clue at all what is going on.

Absolutely all derivation names should have the package name and component name.

> So chances for large-scale caching may exist in theory, but it's not clear to me whether practical considerations will allow us to realize them.

Do you have any other concrete concerns?

> Last but not least, current `Cabal` maintainers don't give a damn about `Setup.hs`. Their `POV` is that people should use `cabal-install` to compile packages, and they'll continue to push features into the `cabal` utility that you don't get in a `Setup.hs` build. Personally, I've considered trying to make that move for quite a while, i.e. it should be possible to use the generic-builder with both `Setup.hs` (to bootstrap `cabal`) and `cabal` as a build driver.

It is true that custom setups are slowly dying, which I also am fine with. .But I think that's a reason *to* do this. `cabal-install` does build components separately, including `Setup.hs` itself when the `setup-depends` Cabal is sufficiently recent. I really like the look of @angerman's stuff, but long term I want to extra the exact build plan from cabal-install than it itself uses: that would only build setup components in the non-`build-type: Simple` case.

[Also, I suspect why might eventually need a bootstrap cabal binary which is also fine with me.]
