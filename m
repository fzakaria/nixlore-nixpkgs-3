From: "plcplc" <plcplc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build ghc-7.10.1 using ghc-7.4.2-binary
Date: Tue, 09 Jun 2015 11:57:55 +0000
Message-ID: <8244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8244
X-GitHub-Login: plcplc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my Nixos laptop (32bit intel) I am unable build ghc-7.10.1. It fails already when trying to start the binary ghc-7.4.2 it seems.

The source is from the nixos-unstable channel as of today.

```
plc-laptop% nix-env -iA nixos.pkgs.haskellPackages.ghc
replacing old ‘ghc-7.8.3-wrapper’
installing ‘ghc-7.10.1’
these derivations will be built:
  /nix/store/viqf7nwqshzackfslj2im9xg7af4s1nm-ghc-7.4.2-binary.drv
  /nix/store/5fa0cic2l33ldz5sg7yp20bgf3hrimn2-ghc-7.8.4.drv
  /nix/store/bgkkz1h6s1pc63ggf6xw605x252zi244-ghc-7.10.1.drv
building path(s) ‘/nix/store/ygp6s44nxv4z7am2g8g52iwqkbgxj04h-ghc-7.4.2-binary’
unpacking sources
unpacking source archive /nix/store/4zj30pw1rzvqshnrcsl9dw1ahdxhlz0z-ghc-7.4.2-    i386-unknown-linux.tar.bz2
source root is ghc-7.4.2
not an ELF executable
cannot find section .interp
missing ELF header
cannot find section .interp
cannot find section .interp
(... repeated some 20~ times, snipped away here for clarity)
cannot find section .interp
cannot find section .interp
not an ELF executable
not an ELF executable
patching sources
configuring
checking for path to top of build tree... /tmp/nix-build-ghc-7.4.2-binary.drv-0/ghc-7.4.2
ghc/stage2/build/tmp/ghc-stage2: error while loading shared libraries: libncurses.so.5: cannot     open shared object file: No such file or directory
Can't work out build platform
builder for ‘/nix/store/viqf7nwqshzackfslj2im9xg7af4s1nm-ghc-7.4.2-binary.drv’ failed with exit    code 1
cannot build derivation ‘/nix/store/5fa0cic2l33ldz5sg7yp20bgf3hrimn2-ghc-7.8.4.drv’: 1    dependencies couldn't be built
cannot build derivation ‘/nix/store/bgkkz1h6s1pc63ggf6xw605x252zi244-ghc-7.10.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bgkkz1h6s1pc63ggf6xw605x252zi244-ghc-7.10.1.drv’ failed
```

The error message seems similar to https://github.com/NixOS/nixpkgs/issues/286, but doesn't otherwise appear related to it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8244
