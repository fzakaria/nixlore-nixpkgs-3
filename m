From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross Compiling Haskell to Windows
Date: Tue, 06 Apr 2021 10:12:41 +0000
Message-ID: <36200.c814002522@nixpkgs.nixlore.dev>
In-Reply-To: <36200@nixpkgs.nixlore.dev>
References: <36200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36200#issuecomment-814002522
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gave it a shot with current master, trying to use 8.8.4 from `nixpkgs.pkgsCross.mingwW64`. I first got stuck with https://github.com/haskell/cabal/issues/5887 which was fixed, it seems, using https://raw.githubusercontent.com/input-output-hk/haskell.nix/11ac089c9ad436defc77fd096e00bebc42adda1d/overlays/patches/ghc/cabal-host.patch. Now I get
```
/nix/store/ix7ig152gf5dxhb9fhfk3v6q4vc3vawb-x86_64-w64-mingw32-binutils-2.31.1/bin/x86_64-w64-mingw32-ld: libraries/base/dist-install/build/HSbase-4.13.0.0.p_o: too many sections (54972)
/nix/store/ix7ig152gf5dxhb9fhfk3v6q4vc3vawb-x86_64-w64-mingw32-binutils-2.31.1/bin/x86_64-w64-mingw32-ld: final link failed: file too big
make[1]: *** [libraries/base/ghc.mk:4: libraries/base/dist-install/build/HSbase-4.13.0.0.p_o] Error 1
```
Probably also just a patch I have to get from somehere… but lunch first.
