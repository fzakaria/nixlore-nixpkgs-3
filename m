From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add example on haskellPackages overlay
Date: Sat, 11 Aug 2018 17:11:03 +0000
Message-ID: <44718.c412288864@nixpkgs.nixlore.dev>
In-Reply-To: <44718@nixpkgs.nixlore.dev>
References: <44718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44718#issuecomment-412288864
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right I updated the revision/hash. Thanks for the help. 
cabal-helper is completely ignored when running the nix-shell but picked up when defined in overlay.

It then fails with
```
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/ld0yjihhlxfz0f7564c287i24jj38wfg-cabal-plan-0.4.0.0.tar.gz
source root is cabal-plan-0.4.0.0
setting SOURCE_DATE_EPOCH to timestamp 1532125614 of file cabal-plan-0.4.0.0/src-topograph/Topograph.hs
patching sources
applying patch /nix/store/0jy5jhk6nfv9a7hak94d0ibr2pxlnqbl-16.patch
patching file cabal-plan.cabal
Hunk #1 FAILED at 93.
1 out of 1 hunk FAILED -- saving rejects to file cabal-plan.cabal.rej
note: keeping build directory '/tmp/nix-build-cabal-plan-0.4.0.0.drv-13'
```
Where does the patch come from ? it doesn't appear in hackage-packages.nix definition of cabal-plan.
