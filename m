From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Wed, 26 Feb 2020 03:26:42 +0000
Message-ID: <80355.c591219722@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-591219722
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that `propagatedBuildInputs` is the right place to add `llvm`. I'd prefer if those builds that need LLVM (on certain) platforms express that dependency explicitly.

It's my understanding that the builds that need LLVM are exactly "things built with ghc822Binary on arm". On current master, for example, trying to build a basic Haskell hello world without nix:
```
$ cat Test.hs
main = putStrLn "Hello, World!"

$ nix run -f . haskell.compiler.ghc822Binary -c ghc -c ./Test.hs
# [ trimmed warnings ]
<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM 3.9
ghc: could not execute: opt
```
It seems to be a runtime dependency of ghc resolved via `PATH`. `propagatedBuildInputs` doesn't exactly capture that. In general it's the kind of thing that would go in a wrapper, is that safe to to apply here?
