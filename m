From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmonad-with-packages: ld problem and can not rebuild xmonad.
Date: Mon, 30 Oct 2017 06:14:11 +0000
Message-ID: <30949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30949
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I do `nixos-rebuild switch` and then `xmonad` did not show up, so I try to rebuild it by `xmonad --recompile` but it failed

    Error detected while loading xmonad configuration file: /home/wizzup/.xmonad/xmonad.hs
    /nix/store/9i5bj3c48vrdb4m4khbhaipvhy3m0bh0-binutils-2.28.1/bin/ld: cannot find -lHSmtl-2.2.1-BLKBelFsPB3BoFeSWSOYj6
    collect2: error: ld returned 1 exit status
    `cc' failed in phase `Linker'. (Exit code: 1)

    Please check the file for errors.

I try to use the minimal configuration but still failed

This is `xmonad.hs`

    import XMonad

    main = xmonad def

And this is the related section of `configuration.nix`

    services.xserver.windowManager.xmonad.enable = true;

The problem just occurred recently, I use `xmonad` without any problem before.

### Steps to reproduce

    $ cd /nix/nixpkgs; git rev-parse HEAD
    dc309e98afc58671d60ec28b9546cc5cc0d085ce

    $ nixos-rebuild -I nixpkgs=/nix/nixpkgs switch

    $ xmonad --recompile

## Technical details

 * System: NixOS: 18.03.git.dc309e9 (Impala)
 * Nix version: nix-env (Nix) 1.11.15
 * Nixpkgs version: "18.03pre118631.66b63d2f5a"
 * Sandboxing enabled: build-use-sandbox = true

---

Update: even without `xmonad` installed, the same error still happens

    [wizzup@ ~]  
    $ xmonad
    The program ‘xmonad’ is currently not installed. You can install it by typing:
      nix-env -iA nixos.xmonad-with-packages
    [wizzup@ ~]  
    $ nix-shell -I nixpkgs=/nix/nixpkgs -p xmonad-with-packages --command xmonad
    Error detected while loading xmonad configuration file: /home/wizzup/.xmonad/xmonad.hs
    /nix/store/9i5bj3c48vrdb4m4khbhaipvhy3m0bh0-binutils-2.28.1/bin/ld: cannot find -lHSmtl-2.2.1-BLKBelFsPB3BoFeSWSOYj6
    collect2: error: ld returned 1 exit status
    `cc' failed in phase `Linker'. (Exit code: 1)

    Please check the file for errors.

    /home/wizzup/.xmonad/xmonad-x86_64-linux: executeFile: does not exist (No such file or directory)
    X Error of failed request:  BadAccess (attempt to access private resource denied)
      Major opcode of failed request:  2 (X_ChangeWindowAttributes)
      Serial number of failed request:  7
      Current serial number in output stream:  8
    [wizzup@ ~]  
    $ Warning: Missing charsets in String to FontSet conversion

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30949
