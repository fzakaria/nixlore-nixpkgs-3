From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc 8.6.3 binary cache
Date: Sun, 07 Apr 2019 20:33:54 +0000
Message-ID: <59132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59132
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've recently updated my nix channels, and did a rebuild. When running `stack build` on a project I've previously built, it seems to be building GHC (which I assume it should not) - which will probably take a rather long time (I think a few hours) to complete.

Previously this would only take a few minutes (I think this is because the GHC version / package was cached / has a binary provided by hydra).

Does nixpkgs have binary caches for older versions? I think something must be broken with 8.6.3 - as setting a much earlier "stack resolver" (in turn an even older version of GHC), does not attempt to build GHC (though possibly this is using my local cache?).

Originally posted here: https://github.com/commercialhaskell/stack/issues/4710
```
stack build -v  
1.9.3 x86_64 hpack-0.31.2
2019-04-07 09:42:01.737262: [debug] Checking for project config at: /home/chris/fromLaptopt/usbflash/Haskell/Blog/stack.yaml
2019-04-07 09:42:01.737431: [debug] Loading project config file stack.yaml
2019-04-07 09:42:01.739431: [debug] Decoding build plan from: /home/chris/.stack/build-plan/lts-13.5.yaml
2019-04-07 09:42:01.739550: [debug] Trying to decode /home/chris/.stack/build-plan-cache/lts-13.5.cache
2019-04-07 09:42:01.742287: [debug] Success decoding /home/chris/.stack/build-plan-cache/lts-13.5.cache
2019-04-07 09:42:01.742386: [debug] PATH is: Just "/home/chris/.local/bin/:/home/chris/bin:/run/wrappers/bin:/home/chris/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/chris/bin:/home/chris/.local/bin"
2019-04-07 09:42:01.742424: [debug] Using a nix-shell environment with nix packages: zlib.dev, zlib.out, haskell.compiler.ghc863, git, gcc, gmp
2019-04-07 09:42:01.742549: [debug] Run process: /run/current-system/sw/bin/nix-shell --pure -E "with (import <nixpkgs> {}); let inputs = [zlib.dev zlib.out haskell.compiler.ghc863 git gcc gmp]; libPath = lib.makeLibraryPath inputs; stackExtraArgs = lib.concatMap (pkg: [ ''--extra-lib-dirs=${lib.getLib pkg}/lib''   ''--extra-include-dirs=${lib.getDev pkg}/include'' ]) inputs; in runCommand ''myEnv'' { buildInputs = lib.optional stdenv.isLinux glibcLocales ++ inputs; STACK_PLATFORM_VARIANT=''nix''; STACK_IN_NIX_SHELL=1; LD_LIBRARY_PATH = libPath;STACK_IN_NIX_EXTRA_ARGS = stackExtraArgs; } \"\"" --run "'/nix/store/2y37ab4sfh38hkl7gwc6mjzl9dj5d0vc-stack-1.9.3/bin/stack' $STACK_IN_NIX_EXTRA_ARGS '--internal-re-exec-version=1.9.3' 'build' '-v'"
these derivations will be built:
  /nix/store/hhj11pbcc7l3ky3rmdv2m0apcbac2022-ghc-8.6.3.drv
building '/nix/store/hhj11pbcc7l3ky3rmdv2m0apcbac2022-ghc-8.6.3.drv'...
unpacking sources
unpacking source archive /nix/store/6al6kpv5m3g2n8wsjk0gvg6jzwyx1bzg-ghc-8.6.3-src.tar.xz
```
## Technical details
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.110, NixOS, 18.09.2474.222950952f1 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2474.222950952f1, unstable-19.09pre173720.d73f16d6767"`
 - channels(chris): `"nixos-18.09.1898.001b34abcb4, unstable-19.03pre166316.15eb4c361c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59132
