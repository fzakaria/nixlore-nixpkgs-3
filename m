From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error while building Sage
Date: Wed, 15 Nov 2017 20:50:50 +0000
Message-ID: <31714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31714
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The newly-fixed Sage package fails to build 😢. @timokau 
```
The following package(s) may have failed to build (not necessarily
during this run of 'make all'):

* package: xz-5.2.2
  log file: /nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/sage-root/logs/pkgs/xz-5.2.2.log
  build directory: /nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/var/tmp/sage/build/xz-5.2.2
```
Here's the log:
```
Found local metadata for xz-5.2.2
Using cached file /nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/sage-root/upstream/xz-5.2.2.tar.gz
xz-5.2.2
====================================================
Setting up build directory for xz-5.2.2
Finished extraction
No patch files found in ../patches
****************************************************
Host system:
Linux localhost 4.9.46 #1-NixOS SMP Wed Aug 30 08:24:43 UTC 2017 x86_64 GNU/Linux
****************************************************
C compiler: gcc
C compiler version:
Using built-in specs.
COLLECT_GCC=/nix/store/p9ikv82r4vyp51mlan01vrncg0fp3pmn-gfortran-6.4.0/bin/gcc
COLLECT_LTO_WRAPPER=/nix/store/p9ikv82r4vyp51mlan01vrncg0fp3pmn-gfortran-6.4.0/libexec/gcc/x86_64-unknown-linux-gnu/6.4.0/lto-wrapper
Target: x86_64-unknown-linux-gnu
Configured with: 
Thread model: posix
gcc version 6.4.0 (GCC) 
****************************************************
WARNING: spkg-install is not executable, making it executable
/nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/sage-root/build/bin/sage-spkg: ./spkg-install: /usr/bin/env: bad interpreter: No such file or directory

real    0m0.001s
user    0m0.000s
sys     0m0.000s
************************************************************************
Error installing package xz-5.2.2
************************************************************************
Please email sage-devel (http://groups.google.com/group/sage-devel)
explaining the problem and including the log file
  /nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/sage-root/logs/pkgs/xz-5.2.2.log
Describe your computer, operating system, etc.
If you want to try to fix the problem yourself, *don't* just cd to
/nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/var/tmp/sage/build/xz-5.2.2 and type 'make' or whatever is appropriate.
Instead, the following commands setup all environment variables
correctly and load a subshell for you to debug the error:
  (cd '/nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/var/tmp/sage/build/xz-5.2.2' && '/nix/store/iyc1xdwsik5lw3j5s76vc94bvqdq4fcg-sage-8.0/sage-root/sage' --sh)
When you are done debugging, you can type "exit" to leave the subshell.
************************************************************************
```

### Steps to reproduce
Build `sage` on rev `b8f7027360855faee9d72956092be2e030a12a5f`.


## Technical details
```
assignments/presentation > nix-shell -p nix-info --run "nix-info -m"
error: undefined variable ‘nix-info’ at (string):1:66
(use ‘--show-trace’ to show detailed location information)
```
However,
```
nix-env (Nix) 1.11.14
```
and I'm building from nixpkgs rev `b8f7027360855faee9d72956092be2e030a12a5f`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31714
