From: "itcowed" <itcowed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-7.10.1: fix user pkg db location for GHCJS
Date: Wed, 06 May 2015 19:13:59 +0000
Message-ID: <7719.c99578013@nixpkgs.nixlore.dev>
In-Reply-To: <7719@nixpkgs.nixlore.dev>
References: <7719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7719#issuecomment-99578013
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan i am not sure that this does what i think it does. i was hoping this would allow me to run ghcjs wrapped with a bunch of haskell packages on the command line, but it still looks like i need to use nix-build to compile my projects to javascript. to clarify, i would expect this patch to allow the following two commands to both be able to run succesfully

```
> ghcjs --make -fno-code Primes.hs

Primes.hs:6:18:
    Could not find module ‘Data.BitVector’
    Perhaps you meant
      Data.Bifunctor (from base-4.8.0.0)
      Data.Vector (from vector-0.10.12.2@vecto_KCnH624EFnj7iNC5rTAKw0)
    Use -v to see a list of the files searched for.

Primes.hs:15:8:
    Could not find module ‘Data.List.NonEmpty’
    Use -v to see a list of the files searched for.
```

vs

```
ghc --make -fno-code Primes.hs
[1 of 1] Compiling Primes          ( Primes.hs, nothing )
```

however we see only ghc is working

each is installed into my profile as hp.ghcWithPackages where hp is haskell.package.ghc7101 and haskell.packages.ghcjs respectively

also, for what it's worth

```
> ghcjs-pkg list | grep -E 'bv|semigroups'
    bv-0.3.0
    semigroups-0.16.2.2
```
