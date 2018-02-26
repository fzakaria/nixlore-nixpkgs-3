From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 23:23:35 +0000
Message-ID: <35543.c368687563@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368687563
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it can be induced through the way propagated dependencies work.
> depsTargetTarget is used by cc-wrapper and GHC propagated as depsTargetTargetPropagated. cc-wrapper uses it for libc, since libc is morally a buildInput downstream. GHC uses it for gmp; likewise, downstream->base->integer-gmp->gmp is morally a buildInputs chain.

IMO these are all "internal" cases that justify knowing more about the system. They don't really seem like things most people making their packages cross-compilable should think about. But yes, these are real, and these systems are horrifying :grinning: 

> stdenv.cc works by making the C compiler a defaultNativeBuildInput. That C compiler runs on the build platform, and targets the host platform. Whenever we use a tool the normal way, as a nativeBuildInput, it's targeting our host platform.

The stdenv.cc case is an implementation detail, it could just as well work by making it a defaultCrossBuildInput. I'm not sure what you mean by "use a tool the normal way".

> Err I dunno about guile, but to build a build != host == target GCC or GHC, you absolutely do need to build twice.

Sorry, I was treating my baseline as the normal non-cross set. What I meant is, `guile` having itself as a `nativeBuildInput` means building guile *three* times: `buildPackages.buildPackages.guile`, `buildPackages.guile`, and finally the `guile` you want. Similarly for all the commits I've made lately adding `buildPackages.buildPackages.foo` to `nativeBuildInputs` (since I didn't realize that `depsBuildBuild`actually does work).

Putting it another way: As a maintainer of packages I want to cross-build, empirically speaking the vast majority of the time I want to think about `depsBuildBuild` and `depsHostTarget`. The few times I want to think about `depsBuildHost`, it's something that should go in a setup hook or a `mkDerivation` variant, not normal packages.
