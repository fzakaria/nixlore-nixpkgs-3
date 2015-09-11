From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `buildTools = [ ghcjs ];` results in file permission error
Date: Fri, 11 Sep 2015 17:35:57 +0000
Message-ID: <9802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9802
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to work around #9175 I had hoped to use Stack to build my project while using Nix to provide GHCJS and other non-Hackage tools (such as Stack itself, for example). However, trying to use both Stack and GHCJS in my nix-shell results in the following error:
```
$ nix-shell --pure test.nix
these derivations will be built:
  /nix/store/rwmh696jvag43hxrwlp1a81g6fchwf6s-ghc-7.10.2.drv
building path(s) ‘/nix/store/p9dg14iyn9dk0mmy1xb6zsq56gxjpada-ghc-7.10.2’
collision between `/nix/store/8swzwadr3ls54jna9rk8hw7bga5qv3zq-ghc-7.10.2/bin/haddock' and `/nix/store/k41ds33459i137dp9qgs8vnih4hvi4r1-haddock-2.16.1/bin/haddock'
builder for ‘/nix/store/rwmh696jvag43hxrwlp1a81g6fchwf6s-ghc-7.10.2.drv’ failed with exit code 2
error: build of ‘/nix/store/rwmh696jvag43hxrwlp1a81g6fchwf6s-ghc-7.10.2.drv’ failed
/home/vagrant/.nix-profile/bin/nix-shell: failed to build all dependencies
```
Installing them via `nix-env -i` works just fine, however:
```
$ nix-env -f "<nixpkgs>" -i -A haskellPackages.stack -A haskell.compiler.ghcjs
installing ‘stack-0.1.4.1’
installing ‘ghcjs-0.1.0’
building path(s) ‘/nix/store/xa6w23y64nwcvzl2nc8aj3c4fryxba83-user-environment’
created 65 symlinks in user environment
```
Running `nix-build` also works fine (although I get a warning about dumping a very large path). I attempted the whole process with a fresh install (via vagrant, as seen in the examples above) and it had the same error. **Is this collision thing a bug, or is this something I can/should fix on my end?**

---

Here are the contents of the nix file I'm using (mostly generated via cabal2nix):
```
{ nixpkgs ? import <nixpkgs> {}, compiler ? "default" }:

let

  inherit (nixpkgs) pkgs;

  ghcjs = pkgs.haskell.compiler.ghcjs; # Added manually

  f = { mkDerivation
      , ...
      , stack # Added manually
      }:
      mkDerivation {
        pname = "foo";
        version = "0.0.0";
        src = ./.;
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [ ... ];
        executableHaskellDepends = [ ... ];
        buildTools = [ stack ghcjs ]; # Added manually
        license = "undefined";
      };

  haskellPackages = if compiler == "default"
                       then pkgs.haskellPackages
                       else pkgs.haskell.packages.${compiler};

  drv = haskellPackages.callPackage f {};

in

  if pkgs.lib.inNixShell then drv.env else drv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9802
