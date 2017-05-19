From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod : Can't find module.
Date: Fri, 19 May 2017 09:39:32 +0000
Message-ID: <25894.c302657610@nixpkgs.nixlore.dev>
In-Reply-To: <25894@nixpkgs.nixlore.dev>
References: <25894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25894#issuecomment-302657610
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it the right way to do but I fix this by add following `envs` in my `.bashrc`

```bash
## nix ghc-paths envs
NIX_GHC_VERSION=$(ghc --numeric-version)
export NIX_GHC="/run/current-system/sw/bin/ghc"
export NIX_GHCPKG="/run/current-system/sw/bin/ghc-pkg"
export NIX_GHC_LIBDIR="/run/current-system/sw/lib/ghc-${NIX_GHC_VERSION}"
# export NIX_GHC_DOCDIR="/run/current-system/sw/share/doc/ghc/html"
```

`NIX_GHC_DOCDIR` is not exists, I expect I have to use `ghcWithHoogle` if I want documents, according to [users-guide-to-the-haskell-infrastructure](https://nixos.org/nixpkgs/manual/#users-guide-to-the-haskell-infrastructure)
