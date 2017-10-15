From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages attempt to run `make check` while cross compiling
Date: Sun, 15 Oct 2017 15:13:32 +0000
Message-ID: <30437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30437
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Some derivations (e.g. `xz`) force `doCheck = true`, which naturally fails while cross-compiling. Presumably these should instead force `doCheck = stdenv.hostPlatform == stdenv.buildPlatform`? @Ericson2314, thoughts?


### Steps to reproduce

```
$ cat test.nix
let
  crossSystem = {
    config = "arm-unknown-linux-gnueabihf";
    arch = "armv7";
    libc = "glibc";
    withTLS = true;
    openssl.system = "linux-generic32";
    platform = nixpkgsCross.pkgs.platforms.armv7l-hf-multiplatform // {
      baseKernelConfig = "xilinx_zynq_defconfig";
    };
  };

  nixpkgsCross = (import ./nixpkgs) { system = builtins.currentSystem; crossSystem = crossSystem; };
in nixpkgsCross.xz
$ nix-build test.nix
```

## Technical details

* System: Debian 9
* Nix version: `nix-env (Nix) 1.11.8`
* Nixpkgs version: 4d20f425fdd4ab19e720795e6b9c81d02eb3418f
* Sandboxing enabled: No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30437
