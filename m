From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 17 Dec 2015 15:56:53 +0000
Message-ID: <6447.c165493022@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-165493022
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news! Implementing @copumpkin's idea finally fixes this issue. I'll make a PR later today; I hope it's not looked on too negatively given how many rebuilds it necessitates.

@peti The commands are,

```
nix-env -i ghc cabal-install
cabbage -a
nix-shell --run 'sh $setup'
cabal configure --enable-benchmarks
cabal build
```

(`cabbage` is a build tool I use that populates cabal sandboxes from the nix store)

I suspect the problem is with packages that have C components. Either GHC or cabal-install is invoking the C compiler in a way that can be a bit tricky to follow, at least for me. I ran into this recently when ensuring that nix frameworks are passed to the C compiler when building hsc files, for example. This subtlety only bit me recently due to the pure-darwin switchover, as, previously, I was apparently still picking up system frameworks on the somewhat infrequent occasions that an hsc file needs headers from a framework.
