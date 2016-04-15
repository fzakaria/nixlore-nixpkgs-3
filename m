From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Fri, 15 Apr 2016 00:31:37 +0000
Message-ID: <10874.c210222269@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-210222269
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Well I didn't say one big PR. I think I've been here long enough to know how _that_ will go :). But I'd like to have some sort of long term plan, just because its all pretty non-trivial.

> I think of stdenv as something similar to Debian's "build-essential", containing all packages necessary for building simple C programs.

I _want_ it to just be that, but while we bootstrap stdenvs specifically its something more.

> IMO all packages should be able to bootstrap themselves, we are pretty close to that (fetchurl is now built-in to Nix)

I mean stdenv as a package set is bootstrapped, i.e. all the `stageN` are stdenvs, not arbitrary package sets.

> What I meant was that, for GCC, using only compilers with host==target (native compiler) or build==host (cross compiler) is sufficient.
> 
> If you wanted to do something with build != host != target, then you would build a native compiler for the host and a cross-compiler for the target (on that host). It's an extra GCC build but pretty small in the grand scheme of things. And regardless of Nixpkgs support, using a build!=host!=target setup in Nix would require a build-farm so that it could build on multiple platforms.

I thought about this for a long, long time, and now agree, though perhaps for different reasons. `build != host != target` compilers not only are strange, but actually useless for us. Consider that with chains of package sets as I defined them above, the dependency dag for any package can't be longer than than the number of package sets (a build dep of a build dep comes from the build pkg set's pkg set, yuck). Worse of all, propagated build deps are now completely broken as they may not run on the same platform.

Instead every "native round" we need to fix the package set so that it's build dep is itself. Unlike our fix-extend ideom here, the idea is that if a package is "already" defined, we don't override it. this ensures bootstrapped packages aren't infinitely bootstrapped. The three forms are roughly

``` nix
let
  stage0 = ... bootstrapTools ...;
  fixedStageSuccN = mkPkgs { bootPkgs = fixedStageSuccN ; ... } // StageN; # "final native stages"
  overridingStageSuccN = mkPkgs { bootPkgs = StageN; ... }; # today's stdenv stages or cross stages.
```

Now I feel that perhaps `mkPkgs` should still take separate buildPkgs, `hostPlatform` and `targetPlatform` parameters, and just assert:

``` nix
(buildPkgs.targetPlatform == hostPlatform) # Basic sanity
  && (buildPkgs.buildPkgs.hostPlatform == buildPkgs.hostPlatform ) # Inductively ensures closure property, I hope
  && (buildPkgs.hostPlatform == hostPlatform) || (targetPlatform == hostPlatform) # No Canadian cross
```

just because anything that cares about `targetPlatform` probably uses autotools anyways. This is a minor quibble, however.
