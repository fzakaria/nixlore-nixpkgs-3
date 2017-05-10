From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linker limit workaround on Darwin causes buildEnv environments to conflict
Date: Wed, 10 May 2017 20:38:46 +0000
Message-ID: <25627.c300605456@nixpkgs.nixlore.dev>
In-Reply-To: <25627@nixpkgs.nixlore.dev>
References: <25627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25627#issuecomment-300605456
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem, merely trying to upgrade my user environment which contained the following:

```
haskellPackages.ghc
haskellPackages.cabal-install
haskellPackages.cabal2nix
```

which results in:
```
building path(s) ‘/nix/store/cs1vaznndfaivhklhv6pbni9n0l41zmj-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/jl3nflpnn9lmnwk0ap6r0rfx9pr0m0hq-cabal2nix-2.2/lib/links/libHShashable-1.2.6.0-AQZDze8miOYLRSXNmI0CCc-ghc8.0.2.dylib’ and ‘/nix/store/4b2i5k6s2cllgzr2r6hfq00g0g93cj86-cabal-install-1.24.0.2/lib/links/libHShashable-1.2.6.0-AQZDze8miOYLRSXNmI0CCc-ghc8.0.2.dylib’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
```

I too worked around the problem by overriding `cabal2nix` with `(haskell.lib.justStaticExecutables haskellPackages.cabal2nix)`.  

I can't help but wonder if there's some way that paths could be merged to avoid this problem.

Ref: #22810
