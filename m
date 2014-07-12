From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Sat, 12 Jul 2014 05:55:33 +0000
Message-ID: <3232.c48803376@nixpkgs.nixlore.dev>
In-Reply-To: <3232@nixpkgs.nixlore.dev>
References: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232#issuecomment-48803376
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Something is very wrong.  I've installed 7.8.3, and am now trying to install all my dependency libraries.  And yet, I'm seeing this while trying to build `sizes`:

```
Loading package cmdargs-0.10.7 ... linking ... done.
ghc: panic! (the 'impossible' happened)
  (GHC version 7.8.2 for x86_64-apple-darwin):
    make_exp (App _ (Coercion _))

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug
```

Or building a local project, `agda-prelude`:

```
Writing new package config file... done.
dyld: Library not loaded: @rpath/libHSAgda-2.4.0.1-ghc7.8.2.dylib
  Referenced from: /nix/store/rf0ji1zc0zf4fkvwp9yjjz2n2v9ibg21-haskell-Agda-ghc7.8.3-2.4.0.1-shared/bin/agda
  Reason: image not found
```

Why would it still be referencing ghc7.8.2?  How can my 7.8.3 build of a package even know about 7.8.2?
