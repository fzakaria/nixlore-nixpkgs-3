From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segfault in Setup when building Haskell packages
Date: Wed, 19 Dec 2018 20:04:31 +0000
Message-ID: <52439.c448726380@nixpkgs.nixlore.dev>
In-Reply-To: <52439@nixpkgs.nixlore.dev>
References: <52439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52439#issuecomment-448726380
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk To debug further I must be able to iterate more quickly, right now I'm stuck in this dependency that will recompile GHC when I change `openblas`:

```
/nix/store/749p6rgih94vdcd8bdvbigbiwcl3pqcf-openblas-0.3.3.drv
/nix/store/xvlapll4syvnsi22w6jyvgwsi8sv1j7i-python3.7-numpy-1.15.3.drv
/nix/store/1c1plclk0w7k70h5hjfazsp0pbkm5jpj-python3.7-Cython-0.29.drv
/nix/store/abqd6m4v1l3lrzkiglkd1sws98prcm0j-python3.7-PyStemmer-1.3.0.drv
/nix/store/1wkm45qp3am1i6n85gbdwhprmbqdgbcy-python3.7-snowballstemmer-1.2.1.drv
/nix/store/8iixy91cdws6qim9d6vbmw348y53p2bj-python3.7-sphinx-1.7.9.drv
/nix/store/lp43k60dkccaksv6lsvkljgypnwnxvhi-ghc-8.4.4.drv
/nix/store/539hw3c9kmrivsy5d9i5cxxbn05bvsfj-cabal2nix-2.12.drv
/nix/store/f5l6viwsn94pbfihh349j3v6psvrj71h-cabal2nix-opencv.drv
/nix/store/f5l6viwsn94pbfihh349j3v6psvrj71h-cabal2nix-opencv.drv
```

Even with your commit d899185 it'll build GHC (though not via `cabal2nix` so at least I can see it immediately). Maybe we can `LD_LIBRARY_PATH` openblas to iterate quickly.
