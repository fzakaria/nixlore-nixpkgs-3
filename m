From: "imalsogreg" <imalsogreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Sun, 31 Dec 2017 03:39:51 +0000
Message-ID: <32947.c354583383@nixpkgs.nixlore.dev>
In-Reply-To: <32947@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#issuecomment-354583383
X-GitHub-Login: imalsogreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I'm seeing
```
...
building path(s) ‘/nix/store/gbi2cwqamac15insqhb8yzl338bwmzk0-haddock-api-2.18.1’, ‘/nix/store/gwq9pbhfq9z5349zyakb2bn7x5pcjf80-haddock-api-2.18.1-data’, ‘/nix/store/vcj4h08c41yasfdhxh4i92as1r8jmal0-haddock-api-2.18.1-doc’
setupCompilerEnvironmentPhase
Build with /nix/store/3b1axvsyr53f4f5nihvpxv3p4hskb3j7-ghc-8.2.2.
ln: failed to create symbolic link '/nix/store/gbi2cwqamac15insqhb8yzl338bwmzk0-haddock-api-2.18.1/lib/links/libHShaddock-library-1.4.4-BXedb9tEAJEKpUW5xu3aRK-attoparsec-ghc8.2.2.dylib': File exists
ln: failed to create symbolic link '/nix/store/gbi2cwqamac15insqhb8yzl338bwmzk0-haddock-api-2.18.1/lib/links/libHShaddock-library-1.4.4-G8iPfxLjJ1KJncaQAcQooZ-ghc8.2.2.dylib': File exists
builder for ‘/nix/store/zjq2bjsnvn6mg50izlnav0mkwjg6m93y-haddock-api-2.18.1.drv’ failed with exit code 1
building path(s) ‘/nix/store/9wcrbw3w1dgmy0g209jxs3adfykmi2fm-happy-1.19.8’, ‘/nix/store/x7adjlzcz42dhmzw60ixf9m7s84lwjvy-happy-1.19.8-doc’
cannot build derivation ‘/nix/store/ksb034msgmaq1pcbayij0vw4ny0gmdhl-hie-haddock-0.1.0.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8jw9zx2l5id8lfgcg563w54mv8dvgzk0-haskell-ide-engine-0.1.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8jw9zx2l5id8lfgcg563w54mv8dvgzk0-haskell-ide-engine-0.1.0.0.drv’ failed
```
(`nix-env -f ~/nixpkgs -iA haskellPackages.haskell-ide-engine -j1`) on macos.
