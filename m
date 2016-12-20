From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.rocksdb-haskell won't compile on OSX
Date: Tue, 20 Dec 2016 14:54:53 +0000
Message-ID: <21215.c268263125@nixpkgs.nixlore.dev>
In-Reply-To: <21215@nixpkgs.nixlore.dev>
References: <21215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21215#issuecomment-268263125
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 when used by upstream package it is still referenced relatively:
```
<no location info>: error:
    ghc: panic! (the 'impossible' happened)
  (GHC version 8.0.1 for x86_64-apple-darwin):
        Loading temp shared object failed: dlopen(/private/var/folders/v0/ydgx93x96375ws14_16p93gr0000gq/T/nix-build-customproject-0.1.0.0.drv-2/ghc69083_0/libghc_68.dylib, 5): Library not loaded: librocksdb.4.13.dylib
  Referenced from: /private/var/folders/v0/ydgx93x96375ws14_16p93gr0000gq/T/nix-build-customproject-0.1.0.0.drv-2/ghc69083_0/libghc_68.dylib
  Reason: image not found
```
