From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages: failed to create OS thread: Cannot allocate memory
Date: Tue, 05 May 2020 18:05:15 +0000
Message-ID: <86496.c624216536@nixpkgs.nixlore.dev>
In-Reply-To: <86496@nixpkgs.nixlore.dev>
References: <86496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86496#issuecomment-624216536
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Your override is working, this resolves my issue. Thanks a lot! I think, I overlooked these lines:
https://github.com/NixOS/nixpkgs/blob/ef0f57ff8ace1040fe9bc983bfe384352cbedcec/pkgs/top-level/haskell-packages.nix#L36
https://github.com/NixOS/nixpkgs/blob/694ac1b127ce34fb3bf5890232e1375b3911867c/pkgs/top-level/haskell-packages.nix#L107
Pehaps I also needed to override `buildHaskellPackages` argument:
https://github.com/NixOS/nixpkgs/blob/ef0f57ff8ace1040fe9bc983bfe384352cbedcec/pkgs/top-level/haskell-packages.nix#L127-L128
and that is why `hedgehog_ghc865_disableLargeAddressSpace_alt` did't work.
