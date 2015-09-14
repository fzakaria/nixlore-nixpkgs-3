From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile gtk2hs-buildtools with GHCJS
Date: Mon, 14 Sep 2015 21:30:44 +0000
Message-ID: <9175.c140211110@nixpkgs.nixlore.dev>
In-Reply-To: <9175@nixpkgs.nixlore.dev>
References: <9175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9175#issuecomment-140211110
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally finished compiling, and there is good news and bad news.

The good news is that 6be6397 solves the issue with `gtk2hs-buildtools`. The bad news is that this reveals a bunch of new problems now:
- Installing `ghcjs-dom` breaks because it still has `ghc` library dependencies in its `libraryHaskellDepends` field. The `ghcjs`-specific fix in [pkgs/development/haskell-modules/configuration-ghcjs.nix#L80](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghcjs.nix#L80) adds the `ghcjs` dependencies via the `buildDepends` field but does not remove the incompatible `ghc` libraries from the `libraryHaskellDepends` field. Changing this line from `buildDepends = [ ... ];` to `libraryHaskellDepends = [ ... ];` appears to solve this for me.
- `reflex-dom` has the same problem ([pkgs/development/haskell-modules/configuration-ghcjs.nix#L88](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghcjs.nix#L88))
- nixpkgs is currently using the `master` branch of `ghcjs`. This is a problem since nixpkgs is also using `ghcjs-dom-0.2.1.0` which is only compatible with the `improved-base` branch of `ghcjs`. Forcing nixpkgs to use `ghcjs-dom-0.1.1.3` allowed me to get past this, revealing the next problem:
- Installing `reflex` fails with numerous errors all along the lines of `Expecting one more argument to ‘DMap (WrapArg f k)’`. Installing it with a manually installed `improved-base` version of GHCJS/cabal-install seemed to work. However, I've gone and messed up my system trying to install a non-`improved-base` version and vagrant/VirtualBox are giving me troubles so I can't say for sure right now whether the problem seems to just be in Nix.
