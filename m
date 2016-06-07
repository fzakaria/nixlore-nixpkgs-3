From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Rust and cargo improvements
Date: Tue, 07 Jun 2016 19:11:40 +0000
Message-ID: <16052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16052
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Enable cross-compiling std crates
- Prepare for the 1.10.0 release when we can bootstrap from release tarball
- Update cargo and use release tarball
- Add scripts to fetch release tarball hashes for supported platforms

To try out rust on arm (depends on https://github.com/NixOS/nixpkgs/pull/15867):
``` nix
with import <nixpkgs> {};

let
  pkgs = import ../../../nixpkgs;
  pkgsNative = pkgs {};
  pkgsCross = pkgs {
    inherit system;
    inherit crossSystem;
  };
  crossSystem = rec {
    config = "arm-linux-gnueabihf";
    bigEndian = false;
    arch = "arm";
    float = "hard";
    fpu = "vfpv3-d16";
    withTLS = true;
    libc = "glibc";
    platform = platforms.armv7l-hf-multiplatform;
    openssl.system = "linux-generic32";
    inherit (platform) gcc;
  };
  rustc = pkgsNative.rustc.override {
    targets = ["armv7-unknown-linux-gnueabihf"];
    targetToolchains = [pkgsCross.gccCrossStageFinal];
  };
  cargo = pkgsNative.cargo.override {
    inherit rustc;
  };
in
stdenv.mkDerivation rec {
    name = "arm-hello";

    buildInputs = [ cargo pkgsCross.gccCrossStageFinal qemu ];

    shellHook = ''
        PS1="rust-arm> "
        alias build="cargo build --target=${rustc.target}"
        alias run-debug="qemu-arm target/${rustc.target}/debug/${name}"
        alias run-release="qemu-arm target/${rustc.target}/release/${name}"
    '';
}
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16052
base-commit: 3bbdfe5df7693b01b35365a0796bb4e29f425167
