From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.djinn fails to build
Date: Thu, 28 Feb 2019 09:32:32 +0000
Message-ID: <56024.c468202222@nixpkgs.nixlore.dev>
In-Reply-To: <56024@nixpkgs.nixlore.dev>
References: <56024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56024#issuecomment-468202222
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think thats due to missing brackets around an expression.

So let me clarifiy what I wrote up there:
If you want just the compiler ghc822 itself (as a binary), you can include haskell.packages.ghc822.ghc in your environment.systemPackages. If you want djinn (built with ghc822) in your path, add  haskell.packages.ghc822.djinn to environment.systemPackages.
If you want a temporary shell with djinn registered with ghc, you can use
nix-shell -p "haskell.packages.ghc822.ghcWithPackages (ps: [ ps.djinn ])".

The same should work with ghc863 instead of ghc822.

If I am not mistaken, you tried to include haskell.packages.ghc822.ghcWithPackages (ps: [ ps.djinn ]) in your environement.systemPackage, which needs to be put in brackets there (for syntactic reasons), like this :
(haskell.packages.ghc822.ghcWithPackages (ps: [ ps.djinn ]))

Doing that should be fine, and will give you a ghc822 binary in your path with the djinn package registered with ghc.
