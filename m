From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [haskell] stm : failed to load, missing "dyn" libraries
Date: Wed, 22 Nov 2017 11:49:11 +0000
Message-ID: <31933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31933
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

Given `test.hs`

    $ cat test.hs 
    import Control.Monad.STM

    main = print "OK"

Run this command

    $ nix-shell -p 'haskellPackages.ghcWithPackages (self: with self; [ stm ])' --run 'runhaskell test.hs' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz

    test.hs:1:1: error:
        Failed to load interface for ‘Control.Monad.STM’
        Perhaps you haven't installed the "dyn" libraries for package ‘stm-2.4.4.1’?
        Use -v to see a list of the files searched for.

Note that `ghc802` is the only version that have problem

    $ for i in 7103 802 821 822 HEAD; do echo $i; nix-shell -p "haskell.packages.ghc${i}.ghcWithPackages (self: with self; [ stm ])" --run 'runhaskell test.hs' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz; done
    7103
    "OK"
    802

    test.hs:1:1: error:
        Failed to load interface for ‘Control.Monad.STM’
        Perhaps you haven't installed the "dyn" libraries for package ‘stm-2.4.4.1’?
        Use -v to see a list of the files searched for.
    821
    "OK"
    822
    "OK"
    HEAD
    "OK"

Also this might related to these two issue #31306 #30949

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03.git.65424ea (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120398.aeff3080d0"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31933
