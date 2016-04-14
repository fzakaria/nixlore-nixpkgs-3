From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Thu, 14 Apr 2016 19:29:59 +0000
Message-ID: <10874.c210112459@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-210112459
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "stdenv" is a nebulous/overloaded concept

I think of stdenv as something similar to Debian's "build-essential", containing all packages necessary for building simple C programs.

> a mini-package set for bootstrapping purposes

IMO all packages should be able to bootstrap themselves, we are pretty close to that (fetchurl is now built-in to Nix)

> use entire pkgsets when booting/cross-compiling---turn bootStdenv into bootPkgs

bootSystem could have a pkgs attribute. I'm not sure how that would work exactly.

> GCC can't do multi-target, so we're bound to support the concept
> 
> > GCC can be built and run twice (and actually is in the nixpkgs bootstrap);
> > Hmm not sure what you mean?

What I meant was that, for GCC, using only compilers with host==target (native compiler) or build==host (cross compiler) is sufficient.

If you wanted to do something with build != host != target, then you would build a native compiler for the host and a cross-compiler for the target (on that host). It's an extra GCC build but pretty small in the grand scheme of things. And regardless of Nixpkgs support, using a build!=host!=target setup in Nix would require a build-farm so that it could build on multiple platforms.

> It seems really we ought to derive system from platform

I think platform should contain the system attribute (and remove it from all-packages arguments), the rest is academic.
