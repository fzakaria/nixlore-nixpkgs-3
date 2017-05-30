From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.llvm-hs doesn't pick up llvm-hs-pure dependency
Date: Tue, 30 May 2017 08:15:21 +0000
Message-ID: <26226.c304807129@nixpkgs.nixlore.dev>
In-Reply-To: <26226@nixpkgs.nixlore.dev>
References: <26226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26226#issuecomment-304807129
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look at the generated expression for `llvm-hs` in `pkgs/development/haskell-modules/hackage-packages.nix`, you'll find that it *does* include `llvm-hs-pure` as a dependency. I suppose the build fails because we use version 4.0.0.0 of that package by default, not 4.1.0.0. It appears that `llvm-hs-pure` is a part of LTS Haskell, but `llvm-hs` is not, otherwise this mismatch would not occur.
