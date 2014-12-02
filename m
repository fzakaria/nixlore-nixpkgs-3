From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal haddock 'cannot satisfy -package-id'
Date: Tue, 02 Dec 2014 18:11:08 +0000
Message-ID: <2468.c65276209@nixpkgs.nixlore.dev>
In-Reply-To: <2468@nixpkgs.nixlore.dev>
References: <2468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2468#issuecomment-65276209
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Benno Fünfstück's response from http://permalink.gmane.org/gmane.linux.distributions.nixos/14990:

> The problem here is that `haddock` can't guess where it should find the packages (all packages are in /nix/store/<somehash>-...). GHC only works because the nix cabal builder takes special care to use a wrapped GHC that also looks in PATH (replacing /bin with /lib/ghc-$ver/, which is kind of a hack IMO) for packages. But haddock isn't wrapped, so it doesn't find the packages.
>
> The solution is to set the GHC_PACKAGE_PATH environment variable to point to the packages. The nix cabal builder does that at the end of the build phase. So, if you do
>
> ```
> $ eval "$configurePhase"  # The nix cabal builder has it's own configure phase, which doesn't use cabal-install but only Cabal
> $ eval "$buildPhase"
> ```
>
> then haddock should work after that, because eval "$buildPhase" will set GHC_PACKAGE_PATH. The only problem with that is that you can't use `cabal configure` anymore, since cabal doesn't support GHC_PACKAGE_PATH. So if you ever need to run `cabal configure` again, you have to unset that environment variable again and re-run the above steps.
