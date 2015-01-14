From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doctest-haskell wrapper
Date: Wed, 14 Jan 2015 11:14:26 +0000
Message-ID: <3363.c69901958@nixpkgs.nixlore.dev>
In-Reply-To: <3363@nixpkgs.nixlore.dev>
References: <3363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3363#issuecomment-69901958
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configuring the shell variables

```
export NIX_GHC="$HOME/.nix-profile/bin/ghc"
export NIX_GHCPKG="$HOME/.nix-profile/bin/ghc-pkg"
export NIX_GHC_DOCDIR="$HOME/.nix-profile/share/doc/ghc/html"
export NIX_GHC_LIBDIR=$(ghc --print-libdir)
```

allows `doctest` to pick up any 3rd-party libraries that are installed with ghc.
