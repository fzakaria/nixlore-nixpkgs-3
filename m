From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: add example on haskellPackages overlay
Date: Wed, 08 Aug 2018 12:22:08 +0000
Message-ID: <44718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44718
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I would like to override some packages in haskellPackages but using overlays instead of the "old way" packageOverrides in config.nix 
https://nixos.org/nixpkgs/manual/#how-to-override-package-versions-in-a-compiler-specific-package-set
I've searched the net for some time and am a bit confused at to what is best (extend/override)
https://github.com/NixOS/nixpkgs/issues/26561
https://github.com/Gabriel439/haskell-nix/issues/53

what I've come up with is 
```
self: prev:
  haskellPackages = prev.haskellPackages.override {
    overrides = hself: hsuper: rec {  
      cabal-helper = prev.haskell.lib.doJailbreak hsuper.cabal-helper;
    };
  };
}

```
but when in a nix repl, haskellPackages.cabal-helper.jailbreak won't exist. I would be very grateful to anyone sharing a working overlay.

It would be nice to have an overlay usage example in the nixpkgs manual too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44718
