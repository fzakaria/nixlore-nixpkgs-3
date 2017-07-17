From: "luigy" <luigy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchzip fails on darwin with "mv: Argument list too long"
Date: Mon, 17 Jul 2017 15:12:54 +0000
Message-ID: <27448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27448
X-GitHub-Login: luigy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`all-cabal-hashes` fails to build on darwin caused by `fetchzip` [here](https://github.com/NixOS/nixpkgs/blob/8253fc2ae56e089fe086942671f9e84c431f2277/pkgs/build-support/fetchzip/default.nix#L48)

```
$ nix-build
building path(s) '/nix/store/8zv0x5px0avmls8za4c01z0m2vzdznlz-all-cabal-hashes-2fad9af969f606e48b3cc38f0dcbbd0c90260c78-src'

trying https://github.com/commercialhaskell/all-cabal-hashes/archive/2fad9af969f606e48b3cc38f0dcbbd0c90260c78.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   176    0   176    0     0    656      0 --:--:-- --:--:-- --:--:--   715
100 38.1M  100 38.1M    0     0  16.1M      0  0:00:02  0:00:02 --:--:-- 19.9M
unpacking source archive /private/var/folders/ns/079m674170vc46by2mp375lc0000gn/T/nix-build-all-cabal-hashes-2fad9af969f606e48b3cc38f0dcbbd0c90260c78-src.drv-0/2fad9af969f606e48b3cc38f0dcbbd0c90260c78.tar.gz
/nix/store/vxkkd6fq44hdcb4cyrw1wi1bly5nkmcs-stdenv-darwin/setup: line 92: /nix/store/qdh0p9v415741fi3i9lxvl598k43zll2-coreutils-8.27/bin/mv: Argument list too long
builder for '/nix/store/wmrzb3grpxlrln02g9qsnd8r3fl4h97l-all-cabal-hashes-2fad9af969f606e48b3cc38f0dcbbd0c90260c78-src.drv' failed with exit code 126
cannot build derivation '/nix/store/0k0ws0a7j2ajz7y7sjgl036gd8sa9f86-cabal2nix-constraints-0.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0k0ws0a7j2ajz7y7sjgl036gd8sa9f86-cabal2nix-constraints-0.8.drv' failed
(use '--show-trace' to show detailed location information)
```

## Technical details

* System: `Darwin machost 15.6.0 Darwin Kernel Version 15.6.0: Mon Jan  9 23:07:29 PST 2017; root:xnu-3248.60.11.2.1~1/RELEASE_X86_64 x86_64 i386 iMac14,2 Darwin`
* Nix version: `nix-env (Nix) 1.11.12`
* Nixpkgs version: `17.09pre110532.50831d543d`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27448
