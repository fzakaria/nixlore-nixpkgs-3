From: "aavogt" <aavogt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages and terminfo issues
Date: Tue, 19 Aug 2014 17:05:22 +0000
Message-ID: <3682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3682
X-GitHub-Login: aavogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

GHC-7.8.3 provides the terminfo package. So 

`haskellPackages.ghcWithPackages (x : [ x.terminfo])`

has a conflict between the `libHSterminfo-0.4.0.0.so` coming from the haskellPackages.terminfo and the haskellPackages.ghc.

To get around this I override the `haskellPackages.terminfo` package with one that does nothing:

```
 myHaskellPackages = haskellPackages.override { extension = self : super :
    let override = pk : extension :
          (builtins.getAttr pk super).override (x : { cabal = x.cabal.override { 
            extension = if builtins.isFunction extension then extension
                            else self : super : extension; } ; }) ;
   in { terminfo = override "terminfo" { installPhase = "mkdir -p $out/bin";}; }
 }
```

the terminfo that comes with ghc cannot find `libncursesw.so`. I think the `pkgs/development/compilers/ghc/7.8.3.nix` should have the path to ncurses hardcoded in ghc's package database:

```
 postInstall = ''
    sed -i "/library-dirs:/ i \            ${ncurses}/lib\ " \
        $out/lib/ghc-${version}/package.conf.d/terminfo*.conf
 '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3682
