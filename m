From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Tue, 16 Apr 2013 07:58:27 +0000
Message-ID: <466.c16431278@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466#issuecomment-16431278
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc-wrapper is used internally to build every Haskell package in Nix, so
it's a build input to everything else in haskellPackages_ghcXYZ. I
believe we can commit a change like this one directly to `master` -- the
number of re-builds is manageable, maybe a 1000 packages or so --, but
the patch should be polished, tested, and ready when we commit it,
because it wouldn't be nice to trigger those kind of re-builds more than
once.

Generally speaking, I believe that `ghcWithPackages` is superior for
generating a GHC environment for end-users, because it interacts nicely
with cabal-install. I have the following code in my
`~/.nixpkgs/config.nix` file:

```
let
  haskellEnv = haskellPackages: haskellPackages.ghcWithPackages (self: with haskellPackages; [
    # Haskell Platform
    async cgi fgl GLUT haskellSrc html HTTP HUnit mtl network OpenGL
    parallel parsec QuickCheck random regexBase regexCompat regexPosix
    split stm syb text transformers vector xhtml zlib cabalInstall alex
    haddock happy primitive
    # other packages
    cmdlib dimensional funcmp hackageDb hledger hledgerLib hlint hoogle
    HStringTemplate monadPar pandoc smallcheck tar uulib permutation
    xmonad xmonadContrib xmonadExtras xmobar
  ]);
in
{
  packageOverrides = pkgs:
  {
    ghcDevEnv = haskellEnv pkgs.haskellPackages_ghc762;
  };
}
```

This approach also makes all documentation available in the generated profile.
