From: "apatil" <apatil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcjs not building on nixos-15.09, nixos-unstable or master
Date: Thu, 25 Feb 2016 19:02:06 +0000
Message-ID: <13458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13458
X-GitHub-Login: apatil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)

Linux anand-mbp 3.18.24 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

15.09.706.45128de (Dingo)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.10
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

16.03pre-git (commit 885acea1dd82b0354ff2b6bcf1268b3031cf93df, the nixos-unstable tip)

Also happens on 15.09 (commit 9220f03d08e4ba914605256aa22ef2a67a9a21ac).
## Describe your issue here

The ghcjs derivation from the nixos-unstable branch won't build.
### Expected result

Successful build of ghcjs derivation
### Actual result
```
Failed to install Cabal-1.22.4.0
cabal: Error: some packages failed to install:
Cabal-1.22.4.0 failed during the configure step. The exception was:
user error (The package 'Cabal' requires Cabal library version -any && >=1.10
but no suitable version is installed.)
ghcjs-boot: error running: /nix/store/6hy4qkmqixdjl5v6nmyi6w7vsp6q3ppj-cabal-in
stall-1.22.8.0/bin/cabal --config-file /nix/store/1qd1l3bxhn4ni62023cyvgmr8h4cd
4hv-ghcjs-0.2.0/lib/ghcjs-0.2.0/cabalBootConfig --ignore-sandbox install ./boot
/cabal/Cabal --global --ghcjs --one-shot --avoid-reinstalls --builddir dist --w
ith-compiler /nix/store/1qd1l3bxhn4ni62023cyvgmr8h4cd4hv-ghcjs-0.2.0/bin/ghcjs
--with-gcc /nix/store/bkllwvss62hch8vgxacnpdnvmlldwfxn-gcc-wrapper-4.9.3/bin/cc
 --with-hc-pkg /nix/store/1qd1l3bxhn4ni62023cyvgmr8h4cd4hv-ghcjs-0.2.0/bin/ghcj
s-pkg --prefix /nix/store/1qd1l3bxhn4ni62023cyvgmr8h4cd4hv-ghcjs-0.2.0 --libdir
 $prefix/lib/$compiler --libsubdir $pkgid --enable-documentation --haddock-html
 --haddock-hoogle --haddock-hyperlink-source --enable-shared --enable-library-p
rofiling --root-cmd /nix/store/1qd1l3bxhn4ni62023cyvgmr8h4cd4hv-ghcjs-0.2.0/lib
/ghcjs-0.2.0/run.sh
exit status: 1
stderr: Warning: No remote package servers have been specified. Usually you wou
ld have
one specified in the config file.
cabal: Error: some packages failed to install:
Cabal-1.22.4.0 failed during the configure step. The exception was:
user error (The package 'Cabal' requires Cabal library version -any && >=1.10
but no suitable version is installed.)

builder for ‘/nix/store/5p7h953rs5zcaswn6r4pp2l22kmkakv6-ghcjs-0.2.0.drv’ faile
d with exit code 1
error: build of ‘/nix/store/5p7h953rs5zcaswn6r4pp2l22kmkakv6-ghcjs-0.2.0.drv’ f
ailed
```
### Steps to reproduce

In nix-repl:
```
pkgs = import ./nixpkgs {}
:b pkgs.haskell.compiler.ghcjs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13458
