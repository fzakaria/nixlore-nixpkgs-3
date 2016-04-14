From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Thu, 14 Apr 2016 05:57:35 +0000
Message-ID: <10874.c209774421@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-209774421
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135317816

Yeah I was inspired by that. A slight difference is I think the intended use of each package should only be a default---any package should be able to be used as a build or host dep with enough explicitness/verbosity.

> My idea is that bootstrapping and cross-compiling are very similar. There's no way to build "native" packages without a bootstrap compiler, and similarly there's no way to build cross-packages without a cross-compiler. ...

Definitely! Right now "stdenv" is a nebulous/overloaded concept---a set of default packages for mkDerivation and a mini-package set for bootstrapping purposes. Now that `all-packages` is no longer insanely fixed, I think its just simpler to just use entire pkgsets both when booting/cross-compiling---turn `bootStdenv` into `bootPkgs`. And it sounds like that's what you want too?

> Target is a GCC-ism; clang always builds with all targets available.

I'm definitely sympathetic---I've always been shocked and appalled not everyone does it the LLVM way, building for all targets. But that said, while software exists that can't do multi-target, we're kind of bound to support the concept. And LLVM-based tool chains in practice seem to still use binutils not lld, so nobody is completely avoiding this in practice.

> Platform vs System.

Thanks for explaining it---reminds me a lot of https://github.com/rust-lang/rfcs/blob/master/text/0131-target-specification.md. It seems really we ought to derive system from platform, and the system string really ought to be a LLVM's target triple if it exists from all) but meaningful changes here might depend on changing nix/hydra?

> And GCC can be built and run twice (and actually is in the nixpkgs bootstrap);

Hmm not sure what you mean? Certainly bootstrapping involves building multiple GCCs no doubt about it.

> There is no need to support the "Canadian Cross", only one level of build/host or host/target distinction is needed. In my proposal it is bootSystem attribute / normal system attribute, I guess you could keep bikeshedding this.
> 
> This could be jury-rigged if needed...

So I guess with a `bootPkgs` setup, technically only the host and target configurations need to be specified. The build configuration can be gotten from `bootPkgs`'s "host" config, (and `bootPkgs`'s target configuration asserted to match the being-constructed pkg set's host config). Of the host and target configs, the latter is far more detailed---things like linux header version don't matter as building a compiler supporting x target should _not_ mean building libraries, downloading src, etc for that target.
