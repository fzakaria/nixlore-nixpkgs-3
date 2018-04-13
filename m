From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enlightenment build failure on master: ecore-evas
Date: Fri, 13 Apr 2018 14:38:05 +0000
Message-ID: <38903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38903
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Switching to a new Nixpkgs with enlightenment enabled fails:
```
unpacking source archive /nix/store/hzy0rhxjk394bd2ldw4czvfhlhligpdn-enlightenment-0.22.3.tar.x
z
source root is enlightenment-0.22.3
setting SOURCE_DATE_EPOCH to timestamp 1521713340 of file enlightenment-0.22.3/po/zh_TW.gmo
patching sources
applying patch /nix/store/zlmfqzms2ca812impwwbph2pm09c9vq8-enlightenment.suid-exes.patch
patching file meson/meson_inst.sh
configuring
meson flags: --buildtype=release         --libdir=/nix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-e
nlightenment-0.22.3/lib --libexecdir=/nix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-
0.22.3/libexec         --bindir=/nix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.
3/bin --sbindir=/nix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.3/sbin         -
-includedir=/nix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.3/include         --
mandir=/nix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.3/share/man --infodir=/ni
x/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.3/share/info         --localedir=/n
ix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.3/share/locale         --prefix=/n
ix/store/y7cqm465s4zg2raqmbw73bbbg3iw0k9y-enlightenment-0.22.3 -Dsystemdunitdir=lib/systemd/use
r
The Meson build system
Version: 0.45.1
Source dir: /tmp/nix-build-enlightenment-0.22.3.drv-0/enlightenment-0.22.3
Build dir: /tmp/nix-build-enlightenment-0.22.3.drv-0/enlightenment-0.22.3/build
Build type: native build
Project name: enlightenment
Native C compiler: /nix/store/487kalv9jm8g5fs3bm5yhby63mcpnbfv-gcc-wrapper-7.3.0/bin/cc (gcc 7.
3.0 "gcc (GCC) 7.3.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Compiler for C supports argument -Wall: YES
Compiler for C supports argument -W: YES
Compiler for C supports argument -Wpointer-arith: YES
Compiler for C supports argument -Wshadow: YES
Compiler for C supports argument -Wno-missing-field-initializers: YES
Compiler for C supports argument -Wfloat-equal: YES
Compiler for C supports argument -Wuninitialized: YES
Compiler for C supports argument -Wundef: YES
Compiler for C supports argument -Wcast-align: YES
Compiler for C supports argument -Wformat=2: YES
Compiler for C supports argument -Wno-format-y2k: YES
Library intl found: NO
Header <features.h> has symbol "__UCLIBC__": NO
Header <features.h> has symbol "__dietlibc__": NO
Checking for function "setenv": YES
Checking for function "unsetenv": YES
Checking for function "clearenv": YES
Has header "features.h": YES
Has header "sys/ptrace.h": YES
Has header "arpa/inet.h": YES
Has header "netinet/in.h": YES
Has header "execinfo.h": YES
Has header "fnmatch.h": YES
Checking for function "fnmatch": YES
Has header "CFBase.h": NO
Has header "security/pam_appl.h": YES
Library pam found: YES
Library m found: YES
Library dl found: YES
Found pkg-config: /nix/store/qv4v30hzv5dvlac461izxbhssn0xgvsn-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Dependency bluez found: NO
Native dependency eeze found: YES 1.20.7
Checking for function "eeze_disk_function": YES
Dependency eeze found: YES (cached)
Library rt found: YES
Native dependency eina found: YES 1.20.7
Native dependency eet found: YES 1.20.7
Native dependency ecore found: YES 1.20.7
Native dependency ecore-ipc found: YES 1.20.7
Native dependency ecore-file found: YES 1.20.7
Native dependency ecore-con found: YES 1.20.7
Native dependency ecore-input found: YES 1.20.7
Native dependency ecore-input-evas found: YES 1.20.7

meson.build:258:0: ERROR: Could not generate cargs for ecore-evas:
```
### Steps to reproduce

Just enabling enlightenment from `master`, commit `546696e367fe94159aa7765313d93caffd11fb37`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.2, NixOS, 18.03.git.9708ae0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.03.899.c87abfae79"`
 - nixpkgs: `/home/deepfire/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38903
