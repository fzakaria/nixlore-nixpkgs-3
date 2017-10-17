From: "flyx" <flyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: langAda does not work with recent GCC versions
Date: Tue, 17 Oct 2017 09:21:35 +0000
Message-ID: <30500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30500
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to setup my environment with an Ada-enabled GCC. Since the `gnat` package uses the rather old GCC 4.5.4, I decided to configure GCC myself. However, trying to build it results in the following error:

```
[...]
applying patch /nix/store/iyxmj1i2bmbsmmim868kl28hsx4ibvsw-gnat-cflags.patch
patching file libada/Makefile.in
Hunk #1 FAILED at 55.
1 out of 1 hunk FAILED -- saving rejects to file libada/Makefile.in.rej
patching file gcc/ada/gcc-interface/Makefile.in
Hunk #1 FAILED at 105.
Hunk #2 FAILED at 193.
2 out of 2 hunks FAILED -- saving rejects to file gcc/ada/gcc-interface/Makefile.in.rej
builder for ‘/nix/store/5ycv4x2g886klq7dclw752w9vhawlxdk-gcc-7.2.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2w15fp7mafha9zsd7zvqxri855imbrx7-gcc-wrapper-7.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/w03zxzsx11bf2hns41yp7l47k7v4y6jy-gcc-wrapper-7.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8bh18x7lhih3zfab7sg4x0d9vx93g6aw-stdenv.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0k26bba27q7ilz5hxij94hvwwz0g49am-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zxci1acfhy04f86daafg9j370knb4p18-nixos-system-pslap11-17.09.1716.68ef4b14bc.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zxci1acfhy04f86daafg9j370knb4p18-nixos-system-pslap11-17.09.1716.68ef4b14bc.drv’ failed
```

I also tried this with gcc48 and gcc49, with the same error message. Nothing newer than gcc45 seems to work with Ada.

### Steps to reproduce

Add this to your `nixpkgs.config`:

```
packageOverrides = pkgs : rec {
  gcc = pkgs.wrapCC (pkgs.gcc7.cc.override {
    langCC = false;
    langAda = true;
    profiledCompiler = false;
    inherit (pkgs.gnatboot);
  });
};
```

Then, try to install gcc (e.g. by putting it into `environment.systemPackages`).

## Technical details

* System: `NixOS 17.09`
* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `17.09.1716.68ef4b14bc`
* Sandboxing enabled: `false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30500
