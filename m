From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel build error: "code model kernel does not support PIC mode"
Date: Fri, 23 Sep 2016 21:11:48 +0000
Message-ID: <18895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18895
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In NixOS 16.03, plain GCC can be used to _manually_ build a kernel:

```
$ wget https://cdn.kernel.org/pub/linux/kernel/v4.x/linux-4.4.21.tar.xz
$ tar xvf linux-4.4.21.tar.xz
$ cd linux-*
$ export NIX_PATH=nixpkgs=/path/to/nixpkgs-16.03
$ nix-shell -p pkgconfig flex bison which ncurses lzop bc gcc --run "make defconfig"
$ nix-shell -p pkgconfig flex bison which ncurses lzop bc gcc --run "make"
[...]
Kernel: arch/x86/boot/bzImage is ready  (#1)
  Building modules, stage 2.
  MODPOST 18 modules
```

But now in NixOS 16.09:

```
[...]
$ export NIX_PATH=nixpkgs=/path/to/nixpkgs-16.09
$ nix-shell -p pkgconfig flex bison which ncurses lzop bc gcc --run "make"
[...]
  CHK     include/generated/utsrelease.h
  CC      kernel/bounds.s
kernel/bounds.c:1:0: error: code model kernel does not support PIC mode
 /*
 ^
make[1]: *** [Kbuild:46: kernel/bounds.s] Error 1
```

Is this due to the recent hardening flags change? Or?
## Technical details
- System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18895
