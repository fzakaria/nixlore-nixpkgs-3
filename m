From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Tue, 02 Jun 2015 13:25:39 +0000
Message-ID: <8129.c107952461@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-107952461
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codedmart, try replacing the line https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L45 with `useCpphs ? true` in your local Nixpkgs repository. That should force use of `cpphs` instead of the native `cpp` implementation. Does that make a difference?

If that doesn't help, then you can also add the following snippet to your `~/.nixpkgs/config.nix` file:
``` nix
{
  packageOverrides = super: let self = super.pkgs; in
  {
    myHaskellPackages = self.haskell.packages.ghc763.override {
      overrides = self: super: {
        mkDerivation = args: super.mkDerivation (args // { doHaddock = false; });
      };
    };
  };
}
```
Then run `nix-env -f "<nixpkgs>" -iA myHaskellPackages.cabal-install` to install from that package set, which has the Haddock phase disabled globally.
