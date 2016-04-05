From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv_32bit.gcc is broken, breaking e.g. virtualbox
Date: Tue, 05 Apr 2016 04:59:08 +0000
Message-ID: <14465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14465
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Virtualbox fails to compile

```
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]
/tmp/nix-build-cuneiform-1.1.0.drv-0/cuneiform-linux-1.1.0/cuneiform_src/Kern/std/src/stdprt.cpp:98:4: warning: deprecated conversion from string constant to 'char*' [-Wwrite-strings]

  Cannot execute 32-bit applications! Either enable 32-bit support in the
  kernel configuration or use --disable-vmmraw to disable 32-bit guests.
Check /tmp/nix-build-virtualbox-5.0.14-4.4.6.drv-0/VirtualBox-5.0.14/configure.log for details
builder for ‘/nix/store/x3ngqp09rlc8jmsvz0v31sjidpcqfmg4-virtualbox-5.0.14-4.4.6.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/nngkx78dk7gd16k1byqn34ffsl92j04x-nixos-system-subi-16.09pre79976.cb44efc.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nngkx78dk7gd16k1byqn34ffsl92j04x-nixos-system-subi-16.09pre79976.cb44efc.drv’ failed
```
### Steps to reproduce

Use unstable small repo
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09pre79294.c58c1f3 (Flounder)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14465
