From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liquid haskell can't find module
Date: Fri, 22 May 2015 17:42:07 +0000
Message-ID: <7945.c104724121@nixpkgs.nixlore.dev>
In-Reply-To: <7945@nixpkgs.nixlore.dev>
References: <7945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7945#issuecomment-104724121
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman, you should add the following snippet to your ~/.bashrc:

``` bash
if [ -e ~/.nix-profile/bin/ghc ]; then
  export NIX_GHC="$HOME/.nix-profile/bin/ghc"
  export NIX_GHCPKG="$HOME/.nix-profile/bin/ghc-pkg"
  export NIX_GHC_DOCDIR="$HOME/.nix-profile/share/doc/ghc/html"
  export NIX_GHC_LIBDIR="$HOME/.nix-profile/lib/ghc-$($NIX_GHC --numeric-version)"
fi
```
