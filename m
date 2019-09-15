From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't install haskellPackages.keter
Date: Sun, 15 Sep 2019 00:38:43 +0000
Message-ID: <68629.c531524471@nixpkgs.nixlore.dev>
In-Reply-To: <68629@nixpkgs.nixlore.dev>
References: <68629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68629#issuecomment-531524471
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jafonsor I think the problem with `keter` is that it is old and it hasn't been updated for recent versions of GHC and its dependent Haskell packages.

If you want to build `keter` from nixpkgs, I'd recommend using an old version of nixpkgs where `keter` was able to be built successfully.

You can find versions of `nixpkgs` where `keter` was able to be successfully built on hydra:

https://hydra.nixos.org/job/nixpkgs/trunk/haskellPackages.keter.x86_64-linux

The last success was the following:

https://hydra.nixos.org/build/66233766#tabs-summary

------------------------------------------------------------------------------------------

Your other option is to jailbreak `keter` and then try to override packages until you find some combination of packages that work.

However, I tried to do this locally and you ended up needing an old version of `process`, which is a GHC core library.

GHC core libraries are somewhat annoying to override.  I wasn't sure of the best way to do this, so I created a thread on discourse: https://discourse.nixos.org/t/how-to-override-ghc-core-library-in-haskell-package/4035
