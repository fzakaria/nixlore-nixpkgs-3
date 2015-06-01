From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 14 days
Date: Mon, 01 Jun 2015 14:08:37 +0000
Message-ID: <8057.c107504054@nixpkgs.nixlore.dev>
In-Reply-To: <8057@nixpkgs.nixlore.dev>
References: <8057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8057#issuecomment-107504054
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce the hydra installer failure because it fails for another reason locally:
```
machine# error: cannot download Encode-Locale-1.03.tar.gz from any mirror
machine# builder for ‘/nix/store/0w5ys792xq16h5hy1zr91c1m7bw14mif-Encode-Locale-1.03.tar.gz.drv’ failed with exit code 1
machine# building path(s) ‘/nix/store/zf623b7jii31xibgrxpm0g77zyvpfsvv-File-Listing-6.04.tar.gz’
machine# cannot build derivation ‘/nix/store/igahvagn5xfb06fpqcbyv06q69riipf5-perl-Encode-Locale-1.03.drv’: 1 dependencies couldn't be built
machine# building path(s) ‘/nix/store/rk0701i7ayb291p9nbn39s0j3a1lc4i1-curl-7.42.1.tar.bz2’
machine# cannot build derivation ‘/nix/store/bd31ar98z54j7awlj43rsb1a9fhnl9kv-perl-libwww-perl-6.05.drv’: 1 dependencies couldn't be built
machine# building path(s) ‘/nix/store/ava4sza6rwykliwqymc52klx6zcfs1gr-gettext-0.19.4.tar.gz’
machine# cannot build derivation ‘/nix/store/rv19b42ixd8lbdjk4z714qjf1zqvyliz-nss-cacert-3.19.1.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/pfp7mqhl4y16q9a036hfgicxyy3dqsh7-nixos-artwork-e71b684.drv’: 1 dependencies couldn't be built
machine# building path(s) ‘/nix/store/ix4x3nnl2cn6j93vb1czg7arhcsy3j9k-nixos-checkout’
machine# cannot build derivation ‘/nix/store/4nkz2kfxhmy40l86m3mrzv6bnc76h932-grub-config.xml.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/8wbi1l0dzjlz991hcvk87yw3qagfga9c-install-grub.sh.drv’: 1 dependencies couldn't be built
machine# cannot build derivation ‘/nix/store/kxw6my91yxa8dkg3i5h1h5g8ppz295aa-nixos-15.06pre-git.drv’: 1 dependencies couldn't be built
machine# error: build of ‘/nix/store/kxw6my91yxa8dkg3i5h1h5g8ppz295aa-nixos-15.06pre-git.drv’ failed
machine: exit status 1
machine: output: 
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
```
Anyway my fix to the nixos-manual that would be:
```
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
@@ -1,11 +1,14 @@
 # This module defines a small NixOS installation CD.  It does not
 # contain any graphical stuff.

-{ config, pkgs, ... }:
+{ config, pkgs, lib, ... }:

 {
   imports =
     [ ./installation-cd-base.nix
       ../../profiles/minimal.nix
     ];
+
+  # Enable in installer, even if minimal profile disables it
+  services.nixosManual.enable = lib.mkOverride 999 true;
 }
```
cc @edolstra
