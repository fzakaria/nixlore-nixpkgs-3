From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages: haddock should use NIX_GHC_LIBDIR by default
Date: Fri, 11 May 2018 18:46:39 +0000
Message-ID: <40377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40377
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description (and steps to reproduce)
```
$ nix-shell '<nixpkgs>' -A haskellPackages.parsec.env

[nix-shell:...]$ ghc --print-libdir
/nix/store/11vv8qns24ikhdfhdyhflgwc34j2j5zf-ghc-8.0.2-with-packages/lib/ghc-8.0.2

[nix-shell:...]$ haddock --print-ghc-libdir
/nix/store/snpnx6gdggvjpdig04n4q7x2yd1bgjbb-ghc-8.0.2/lib/ghc-8.0.2

[nix-shell:....]$ haddock -B$NIX_GHC_LIBDIR --print-ghc-libdir
/nix/store/11vv8qns24ikhdfhdyhflgwc34j2j5zf-ghc-8.0.2-with-packages/lib/ghc-8.0.2
```
## Expected behavior:

The haddock executable, like the ghc executable, should probably be a shell script that uses -B internally, so that all three commands above return the same path.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3243.bca2ee28db4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3243.bca2ee28db4"`
 - channels(b): `"unstable-18.09pre139651.6db7f92cc2a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40377
