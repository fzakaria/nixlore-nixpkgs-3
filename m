From: "cah6" <cah6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Listing haskell ghc802 packages fails
Date: Mon, 13 Aug 2018 15:10:34 +0000
Message-ID: <44987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44987
X-GitHub-Login: cah6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Not sure if I'm doing something wrong, but while `nix-env -f "<nixpkgs>" -qaP -A haskell.packages.ghc822` returns all ghc822 packages,  `nix-env -f "<nixpkgs>" -qaP -A haskell.packages.ghc802` throws an error:
```
$ nix-env -f "<nixpkgs>" -qaP -A haskell.packages.ghc802
error: anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/development/haskell-modules/hackage-packages.nix:48851:6 called without required argument 'ghc-compact', at /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/development/haskell-modules/make-package-set.nix:88:27
```
Do I need to somehow feed ghc-compact into this?

## Technical details

My info:
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.52 MiB download, 2.51 MiB unpacked):
  /nix/store/9bkj2zjc8jdzwgwdwb5d890hrhrk9d3g-bash-4.4-p12-dev
  /nix/store/d5ki460cwwydf93f31is95sqpcf334r4-bash-4.4-p12-info
  /nix/store/f1rp3j71id6g6zcmiafrksmw1cgydl9k-bash-4.4-p12-doc
  /nix/store/fskpf2pdlgn4gm2kay7lfbw1cmjil6s3-bash-4.4-p12-man
  /nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv
copying path '/nix/store/f1rp3j71id6g6zcmiafrksmw1cgydl9k-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/d5ki460cwwydf93f31is95sqpcf334r4-bash-4.4-p12-info' from 'https://cache.nixos.org'...
copying path '/nix/store/9bkj2zjc8jdzwgwdwb5d890hrhrk9d3g-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/fskpf2pdlgn4gm2kay7lfbw1cmjil6s3-bash-4.4-p12-man' from 'https://cache.nixos.org'...
copying path '/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.03.132618.0f73fef53a9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(cah6): `"nixos-18.03-18.03.132618.0f73fef53a9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44987
