From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-mod : Can't find module.
Date: Thu, 18 May 2017 14:14:38 +0000
Message-ID: <25894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25894
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
* ghc-mod error with `Failed to load interface for ‘System.Random’`

### Steps to reproduce
* use following setting in configuration.nix

```    
environment.systemPackages = with pkgs; [
  (haskellPackages.ghcWithPackages 
    (self: with self; [
        # tools
        ghc-mod
        hlint
        xmobar
        xmonad

        # libs
        random
        xmonad-contrib
        xmonad-extras
  ]))
];
```

* nixos-rebuild switch
* reboot

## Technical details

* System: NixOS: `17.09pre107265.0afb6d789c (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `"17.09pre107265.0afb6d789c"`
* Sandboxing enabled: `build-use-sandbox = false`

## Additional information
`random` is found on `ghc` but not `ghc-mod`

    $ ghc-pkg list | grep -i random
        MonadRandom-0.5.1
        random-1.1

    $ ghc-mod list | grep -i random

testfile is compiled but fail on `ghc-mod`

    $ cat test.hs
    import System.Random

    main = undefined

    $ ghc-mod check test.hs
    test.hs:1:1:Failed to load interface for ‘System.Random’Use -v to see a list of the files searched for.

    $ ghc test.hs

Also I clear the env by `nix-env -e '*'` to make sure there is no shadow 

    $ nix-env -q

    $ sudo nix-env -q
    [sudo] password for wizzup:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25894
