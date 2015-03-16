From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Mon, 16 Mar 2015 17:49:20 +0000
Message-ID: <6390.c81839035@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-81839035
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@giogadi I think those steps are mistaken as they won't place `ghc` in your user environment, which seems to be required by cabal. I suggest using `haskellngPackages.ghcWithPackages` instead, which will pull in ghc as well as any other haskell packages you want. The simple version would look something like

```
my-haskell-env = haskellngPackages.ghcWithPackages (pkgs: [ pkgs.cabal-install pkgs.cabal2nix ]);
```

which will give you ghc, cabal-install, and cabal2nix.

I use a slightly more involved version (https://github.com/gridaphobe/dotfiles/blob/master/nixpkgs/config.nix#L111), feel free to borrow anything.

As to the `libSystem` issue, it might be related, but I haven't been able to reproduce it.
