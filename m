From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: All boot libraries get added to pkgdb
Date: Mon, 18 Jun 2018 11:41:36 +0000
Message-ID: <42069.c398026689@nixpkgs.nixlore.dev>
In-Reply-To: <42069@nixpkgs.nixlore.dev>
References: <42069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42069#issuecomment-398026689
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are two problems currently that make things difficult:

1. Boot libraries are not first-class in nixpkgs, that is, it is impossible to see them in function arguments and handle separately.
2. GHC, even when it is meant as a build-tool (i.e. compiler), is treated by the pkgdb population logic as a Haskell library.

So, here are my ideas:

1. In order to fix point 1 what we could do is, instead of `null`-ing out core packages, replace them with fake ones, that will contain just a single package config file. This way boot packages will be actual derivations, not `null`s, and it will be possible to add each of them separately to pkgdb. (Currently it is only possible to add all of them at once, because they all are in `ghc`.)
2. Separate GHC the compiler and GHC the library. Well, this will actually be handled automatically if we replace `haskellPackages.ghc` with a fake library, created as described earlier, which will contain only one package config file. The question is what will break.
3.  (a) Then we can integrate some weird hack into the bash part of the generic builder which, when iterating over `$pkgsBuild*`, will be able to detect `ghc` the compiler and not copy package configs from it.
    
    (b) Or we can simply remove package config files from `lib/` when building `ghc` the compiler.
    
    (c) Or we can rewrite the generic builder in such a way that it does not rely on `pkg*` variables being set by someone else, but instead directly work with `haskellBuildInputs`. I am not sure, but I think the reason `pkgs*` variables from `setup.sh` are being used is that they handle propagation. I bet something can be done with it. E.g. one option would be to store the pkgdb each package was built with in `nix-support` and easily propagate via it.

What do you think?
