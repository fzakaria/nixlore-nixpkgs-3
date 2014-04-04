From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Perhaps ghcWithPackages should change the GHC.Paths module
Date: Fri, 04 Apr 2014 21:58:52 +0000
Message-ID: <213.c39615862@nixpkgs.nixlore.dev>
In-Reply-To: <213@nixpkgs.nixlore.dev>
References: <213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213#issuecomment-39615862
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghc-mod` is a wrapper script these days that figures out all necessary flags to pass to the real executable in order to make Haskell packages visible that are found in the same profile as ghc-mod itself.

Users of `ghcWithPackages` who don't want to rely on this kind of behind-the-scenes magic can solve these issues deterministically by adding the following snippet to their ~/.bashrc:

```
NIX_GHC=$(type -p ghc)
if [ -n "$NIX_GHC" ]; then
  eval $(grep export "$NIX_GHC")
fi
```

This will set the variables `NIX_GHC_DOCDIR`, `NIX_GHCPKG`, `NIX_GHC_LIBDIR`, and `NIX_GHC` properly so that the built-in ghc-paths module does the right thing.
