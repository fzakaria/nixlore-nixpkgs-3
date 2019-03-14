From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: busybox assumes you are using GCC when cross compiling
Date: Thu, 14 Mar 2019 21:37:56 +0000
Message-ID: <57670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57670
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cross compiling busybox with Clang gives an error when it tries to use gcc:

```
/build/busybox-1.30.1/scripts/gcc-version.sh: line 11: x86_64-unknown-linux-musl-gcc: command not found
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j6 -l6 SHELL=/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash
/build/busybox-1.30.1/scripts/gcc-version.sh: line 11: x86_64-unknown-linux-musl-gcc: command not found
  SPLIT   include/autoconf.h -> include/config/*
  GEN     include/bbconfigopts.h
  GEN     include/common_bufsiz.h
  GEN     include/embedded_scripts.h
  HOSTCC  applets/usage
  HOSTCC  applets/applet_tables
  GEN     include/usage_compressed.h
  GEN     include/applet_tables.h include/NUM_APPLETS.h
  GEN     include/applet_tables.h include/NUM_APPLETS.h
  CC      applets/applets.o
/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash: x86_64-unknown-linux-musl-gcc: command not found
make[1]: *** [scripts/Makefile.build:198: applets/applets.o] Error 127
make[1]: *** Waiting for unfinished jobs....
  HOSTCC  applets/usage_pod
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57670
