From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod not currently compatible with Cabal 1.22
Date: Fri, 08 May 2015 12:06:52 +0000
Message-ID: <6496.c100212370@nixpkgs.nixlore.dev>
In-Reply-To: <6496@nixpkgs.nixlore.dev>
References: <6496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6496#issuecomment-100212370
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan, install `cabal-install` like so:

```
$ nix-env -iA haskell-ng.packages.ghc784.cabal-install_1_18_0_8
```

You can see the list of available packages by running

```
$ nix-env -qaP -A haskell.packages.ghc784
```
