From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell opencv doesn't build anymore
Date: Mon, 01 Oct 2018 11:54:33 +0000
Message-ID: <47595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47595
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

To run some haskell programs (which use opencv), I use the following `shell.nix`. This works fine with nixos-18.03, but it fails with more recent channels (nixos-18.09-beta, unstable).

```nix
# shell.nix
let

  config = {
    packageOverrides = pkgs: {
      haskellPackages = pkgs.haskellPackages.override {
        overrides = haskellPackagesNew: haskellPackagesOld: rec {
          opencv = pkgs.haskell.lib.dontCheck haskellPackagesOld.opencv;
        };
      };
    };
  };

  #rev = "18.03";           # succeeds
  rev = "18.09-beta";       # fails
  url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
  pkgs = import (fetchTarball url) { config = config; };

in

(pkgs.haskellPackages.mkDerivation {
  pname = "myexec";
  version = "0.1";
  src = ./.;
  isLibrary = false;
  isExecutable = true;
  executableHaskellDepends = with pkgs.haskellPackages; [
    opencv
  ];
  license = pkgs.stdenv.lib.licenses.mit;
}).env
```

The `nix-shell` command fails and prints the following error message.

```console
...
[71 of 71] Compiling OpenCV.VideoIO.VideoWriter ( src/OpenCV/VideoIO/VideoWriter.hs, dist/build/OpenCV/VideoIO/VideoWriter.p_o )
/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: cannot find -lm
/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: cannot find -lgcc_s
/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: cannot find -lc
/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/ld: cannot find -lgcc_s
collect2: error: ld returned 1 exit status
builder for '/nix/store/wb015d0vf0rmyrzj2wn4pm70cjxybv3x-opencv-0.0.2.1.drv' failed with exit code 1
cannot build derivation '/nix/store/xgjjnl48aiq9ambfjvgkvr24prfh1bd3-ghc-8.4.3-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xgjjnl48aiq9ambfjvgkvr24prfh1bd3-ghc-8.4.3-with-packages.drv' failed
```

## Technical details

```console
$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/home/julien/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '/home/julien/.nix-defexpr/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.71, NixOS, 19.03pre153158.7df10f388da (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre153158.7df10f388da"`
warning: Nix search path entry '/home/julien/.nix-defexpr/channels' does not exist, ignoring
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47595
