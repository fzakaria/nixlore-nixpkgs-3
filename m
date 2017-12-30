From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Sat, 30 Dec 2017 20:42:52 +0000
Message-ID: <32969.c354567273@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-354567273
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, here is something that doesn't work: Adding the following lines to `nixpkgs/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix`:
```nix
# cabal-helper-0.7.3.0 needs Cabal<1.25
  cabal-helper = overrideCabal super.cabal-helper (drv: {
       setupHaskellDepends = [
         self.base self.Cabal_1_24_2_0 self.containers self.directory self.filepath
         self.process self.template-haskell self.transformers
       ];
  });
```
