From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 20:53:14 +0000
Message-ID: <43017.c402849154@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-402849154
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I wish your second comment was correct! The problem is `haskellPackageSet.ghc` today is a *lie*, it is not the GHC built in that package set, as would be consistent with everything else, but the GHC used to build that package set.

`stdenv` has the same issue: `pkgs.stdenv.cc` is not the `gcc` or `clang` from `pkgs`, but the `gcc` or `clang` from `buildPackages`. But least `stdenv.cc` has a "meta-package"-sounding name (to use the Debian term). That's one of the reasons I really like your `ghc`-to-`compiler` rename: it also gives it a "meta-package"-sounding name for consistency with `stdenv`. Then also we can make `buildPackages.ghc` normal again if we every get `ghc` building like a normal package, too :crossed_fingers: :crossed_fingers: :crossed_fingers: :crossed_fingers:. Put another way, we need some sort of alias / can't just hard-code `buildPackages.ghc` were as we may be using another compiler, like GHCJS (`buildPackages.ghcjs` someday).
