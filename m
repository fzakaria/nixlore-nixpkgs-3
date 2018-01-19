From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Fri, 19 Jan 2018 10:26:07 +0000
Message-ID: <7792.c358926376@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-358926376
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I get the same symptoms, but given that this is in the context of an entirely new GHC definition (https://github.com/NixOS/nixpkgs/pull/34023), I'm not really sure the bug is the same.

But, for the record, the symptoms are:
- attempt to enter a `nix-shell` fails, during a `ghc-pkg check`
- the `reflex` package is said to be broken
- ..because `MemoTrie` couldn't be found:
```
There are problems in package reflex-0.5:
  Warning: haddock-interfaces: /nix/store/s6il1wrbkvrnlnz5y97hs6f4d2y8d1k7-reflex-0.4.0.1/share/doc/x86_64-linux-ghc-8.4.20180115/reflex-0.5/html/reflex.haddock doesn't exist or isn't a file
  Warning: haddock-html: /nix/store/s6il1wrbkvrnlnz5y97hs6f4d2y8d1k7-reflex-0.4.0.1/share/doc/x86_64-linux-ghc-8.4.20180115/reflex-0.5/html doesn't exist or isn't a directory
  dependency "MemoTrie-0.6.8-93uZB8uRGVUJYCCxwHIALD" doesn't exist
```

The interesting part, though, is that `ghc-pkg` refers to the missing `MemoTrie` package by an ID that is qualified with a hash -- and the `reflex`'s `MemoTrie` dependency has that ID:
```
# 1. reflex path examined by ghc-pkg`
nix-store --query --deriver /nix/store/s6il1wrbkvrnlnz5y97hs6f4d2y8d1k7-reflex-0.4.0.1
/nix/store/7v64jygdwk53glhhkfx5r0kwki5s3ghl-reflex-0.4.0.1.drv

# 2. reflex derivation -> MemoTrie derivation
nix-store --query --references /nix/store/7v64jygdwk53glhhkfx5r0kwki5s3ghl-reflex-0.4.0.1.drv | grep MemoTrie
/nix/store/1mr7qkj150pmschj0qs0kyrp5vr1jg7a-MemoTrie-0.6.8.drv

nix-store --realise /nix/store/1mr7qkj150pmschj0qs0kyrp5vr1jg7a-MemoTrie-0.6.8.drv
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
/nix/store/vl9cvc6k4yi4bwnj96ynbqkx1cyb20lg-MemoTrie-0.6.8

ls /nix/store/vl9cvc6k4yi4bwnj96ynbqkx1cyb20lg-MemoTrie-0.6.8/lib/ghc-8.4.20180115/package.conf.d/
MemoTrie-0.6.8-93uZB8uRGVUJYCCxwHIALD.conf
```

I.e. the `MemoTrie-0.6.8-93uZB8uRGVUJYCCxwHIALD`, that `ghc-pkg` claims that it doesn't exist -- does exist, but is somehow inaccessible in the GHC environment built by `nix-shell`?
