From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build of `pandoc-crossref` failed
Date: Fri, 20 Apr 2018 17:11:56 +0000
Message-ID: <39266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39266
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

try to build `haskellPackages.pandoc-crossref`, failed with message:
```
Setup: Encountered missing dependencies:
  pandoc >=2.1.3 && <2.2
```
then try to build  `haskellPcakges.pandoc-crossref.override{ pandoc = haskellPackages.pandoc_2_1_3; }`
get
```
Setup: Encountered missing dependencies:
pandoc-types >=1.17.4.2 && <1.18
```
However, try to build `haskellPackages.pandoc_2_1_3.override{ pandoc-types = haskellPackages.pandoc-types_1_17_4_2; }` results in:
```
Using Cabal-2.0.1.0 compiled by ghc-8.2
Using compiler: ghc-8.2.2
Using install prefix: /nix/store/169w1xkhcnw11jnbjrp41pizy09afj36-pandoc-2.1.3
Executables installed in:
/nix/store/169w1xkhcnw11jnbjrp41pizy09afj36-pandoc-2.1.3/bin
Libraries installed in:
/nix/store/169w1xkhcnw11jnbjrp41pizy09afj36-pandoc-2.1.3/lib/ghc-8.2.2/pandoc-2.1.3
Dynamic Libraries installed in:
/nix/store/169w1xkhcnw11jnbjrp41pizy09afj36-pandoc-2.1.3/lib/ghc-8.2.2/x86_64-osx-ghc-8.2.2
Private executables installed in:
/nix/store/169w1xkhcnw11jnbjrp41pizy09afj36-pandoc-2.1.3/libexec/x86_64-osx-ghc-8.2.2/pandoc-2.1.3
Data files installed in:
/nix/store/nc3a9vk7qjnf0sirljagqak006qxzpfq-pandoc-2.1.3-data/share/ghc-8.2.2/x86_64-osx-ghc-8.2.2/pandoc-2.1.3
Documentation installed in:
/nix/store/kqvhms42y8mzswb9k6wp6lljjpl6mp8q-pandoc-2.1.3-doc/share/doc
Configuration files installed in:
/nix/store/169w1xkhcnw11jnbjrp41pizy09afj36-pandoc-2.1.3/etc
No alex found
Using ar found on system at:
/nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/ar
No c2hs found
No cpphs found
No doctest found
Using gcc version 4.2.1 given by user at:
/nix/store/my7vvyzksm9yrfj3lf9f60592w5s8zz3-clang-wrapper-5.0.1/bin/clang
Using ghc version 8.2.2 found on system at:
/nix/store/dc6lz2fdzkac7y2ll6xcn1dhpykxlxqd-ghc-8.2.2/bin/ghc
Using ghc-pkg version 8.2.2 found on system at:
/nix/store/dc6lz2fdzkac7y2ll6xcn1dhpykxlxqd-ghc-8.2.2/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.18.1 found on system at:
/nix/store/dc6lz2fdzkac7y2ll6xcn1dhpykxlxqd-ghc-8.2.2/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/dc6lz2fdzkac7y2ll6xcn1dhpykxlxqd-ghc-8.2.2/bin/hpc
Using hsc2hs version 0.68.2 found on system at:
/nix/store/dc6lz2fdzkac7y2ll6xcn1dhpykxlxqd-ghc-8.2.2/bin/hsc2hs
Using hscolour version 1.24 found on system at:
/nix/store/i89ik00ygf59dx1kbmmlb171bvbfjhah-hscolour-1.24.4/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/2r713ilys766hjyyz6m2kg48mwfypd01-cctools-binutils-darwin-wrapper/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using runghc version 8.2.2 found on system at:
/nix/store/dc6lz2fdzkac7y2ll6xcn1dhpykxlxqd-ghc-8.2.2/bin/runghc
Using strip found on system at:
/nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
Using tar found on system at:
/nix/store/k9yibbsglfkj44j7sa5ckm7svba9w34n-gnutar-1.30/bin/tar
No uhc found
*** abort because of serious configure-time warning from Cabal
```
Build of `haskellPackages.pandoc-types_1_17_4_2` finished sucessfully.

### Steps to reproduce

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39266
