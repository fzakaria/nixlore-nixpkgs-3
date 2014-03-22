From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.haskellPlatform does not ghc-pkg check ?
Date: Sat, 22 Mar 2014 11:47:46 +0000
Message-ID: <1987.c38349406@nixpkgs.nixlore.dev>
In-Reply-To: <1987@nixpkgs.nixlore.dev>
References: <1987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1987#issuecomment-38349406
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. Personally, I use the following setup in my config.nix:

```
# ~/.nixpkgs/config.nix

let
  haskellEnv = haskellPackages: with haskellPackages; [
    # Haskell Platform
    async attoparsec caseInsensitive cgi fgl GLUT GLURaw haskellSrc
    hashable html HTTP HUnit mtl network OpenGL OpenGLRaw parallel
    parsec QuickCheck random regexBase regexCompat regexPosix split stm
    syb text transformers unorderedContainers vector xhtml zlib
    cabalInstall_1_18_0_3 /*alex_3_1_3*/ /*haddock*/ /*happy_1_19_2*/ primitive
    # other packages
    cmdlib dimensional funcmp hackageDb hlint hoogle HStringTemplate
    monadPar pandoc smallcheck tar uulib permutation criterion graphviz
    async hspec HList dimensionalTf doctest testFramework monadLoops
    testFrameworkHunit wlPprint polyparse uuParsinglib monadPeel
    hashtables terminalProgressBar systemFilepath systemFileio arithmoi
    modularArithmetic lens ghcPaths dataMemocombinators nats
    # tools
    BNFC
    ghcMod
    xmonad xmonadContrib xmonadExtras xmobar
  ];
in
{
  packageOverrides = pkgs:
  {
    ghcDevEnv = pkgs.haskellPackages.ghcWithPackages haskellEnv;
  };
}
```

I commented a few packages out because to avoid collisions (they were picked up as dependencies from other libraries already and thus ended up being included twice in that list), but it's always possible to fall back to `ghcWithLibrariesOld` if this kind of stuff gets too tedious. We should really make our wrapper more intelligent to avoid these kind of issues in the first place, but so far the problems haven't been serious enough to motivate anyone to tackle this.
