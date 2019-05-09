From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.pkgsCross.raspberryPi.stdenv works but not pkgs.pkgsCross.raspberryPi.clangStdenv
Date: Thu, 09 May 2019 18:30:02 +0000
Message-ID: <61205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61205
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I tried to crosscompile a simple tiny C++ application on x86_64 for the Raspberry Pi using `pkgs.pkgsCross.raspberryPi`.
This works nicely with `stdenv` from that set, but not with `clangStdenv`.

### Steps to reproduce

The code is here: https://github.com/tfc/nix_cpp_crosscompile/

Run the following nix command:

```bash
$  nix-build release.nix -A raspberry-clang
```

This will fail while trying to build `/nix/store/2kc1pn93i94k4c6cjgpsy3bssizi8760-cross-compile-example-armv6l-unknown-linux-gnueabihf.drv`.
I am not sure how to debug this as in the cross compilation setup expressions i quickly feel lost.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.03.172500.aade6ded796 (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(tfc): `"home-manager-19.03"`
 - channels(root): `"nixos-19.03.172500.aade6ded796, nixos-unstable-19.09pre178539.d457e31d9ec"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61205
