From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal haddock 'cannot satisfy -package-id'
Date: Sat, 14 Jun 2014 09:47:46 +0000
Message-ID: <2468.c46083521@nixpkgs.nixlore.dev>
In-Reply-To: <2468@nixpkgs.nixlore.dev>
References: <2468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2468#issuecomment-46083521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into the same issue. Try
```
$ cabal haddock --executables --haddock-option=--optghc=-v
```
You should get something along these lines:
```
Using binary package database: /nix/store/1jp3vsjcl8ydiy92lzyjclwr943vh5lx-ghc-7.6.3/lib
*** Deleting temp files:                    
Deleting: 
*** Deleting temp dirs:
Deleting: 
<command line>: cannot satisfy -package-id optparse-applicative-0.8.0.1-a44aa9a6e29ef927
    (use -v for more information)
```
So Haddock uses this [binary cache](http://www.haskell.org/ghc/docs/latest/html/users_guide/packages.html#package-databases) living at GHC's place in the store. The problem is that this file can't possibly know about GHC packages in other derivations.

The same problem shows up if I use my `~/.nix-profile` directly because the same cache gets symlinked.

 I don't have a working solution. We can't go `ghc-pkg recache` directly since we're not allowed to ovewrite the output of derivations, but it should probably be done as a way of building `user-environment` by merging information from several derivations or something...
