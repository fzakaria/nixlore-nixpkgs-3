From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ide-engine reports "can't find package database at $packageConfDir"
Date: Wed, 05 Jun 2019 02:49:24 +0000
Message-ID: <55539.c498918720@nixpkgs.nixlore.dev>
In-Reply-To: <55539@nixpkgs.nixlore.dev>
References: <55539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55539#issuecomment-498918720
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember having had this problem at some point (I might even have opened the same issue as yours). I think I had to export the variables of the ghc wrapper . Right now I use shellFor that automatically exports these $NIX_GHC_ variables and solve the problem. Here is an excerpt of my shell.nix

```
  compiler.shellFor {
  # the dependencies of packages listed in `packages`, not the
  packages = p: with p; [
    (import ./. { inherit compiler;})
  ]
  ++ [

  ]
  ;
  withHoogle = true;
  nativeBuildInputs = [
    all-hies.versions."${compilerName}"

    haskellPackages.cabal-install
    haskellPackages.gutenhasktags  # taken from my overlay
    haskellPackages.hasktags
    # haskellPackages.nvim-hs
    haskellPackages.nvim-hs-ghcid

  ];

  # export HIE_HOOGLE_DATABASE=$NIX_GHC_DOCDIR as DOCDIR doesn't exist it won't work
  # or an interesting
  # shellHook = "eval $(grep export ${ghc}/bin/ghc)";
  # echo "importing a custom nvim ${my_nvim}"
  # export PATH="${my_nvim}/bin:$PATH"
  shellHook = ''

    # check if it's still needed ?
    export HIE_HOOGLE_DATABASE="$NIX_GHC_LIBDIR/../../share/doc/hoogle/index.html"
    source ./run_daemon

  
  '';

  }
```
