From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc no longer builds on armv7l-linux
Date: Mon, 30 Apr 2018 01:09:10 +0000
Message-ID: <39697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39697
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

master branch fails to build glibc. This is a regression since about Apr 4th. Since then, glibc 2.26 has been replaced by 2.27, but trying to backport 2.26 leaves me with the same error, which must be cause by some other change:
```
gcc -nostdlib -nostartfiles -r -o /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/Scrt1.o /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/start.os /tm$
/nix-build-glibc-2.26-131.drv-0/build/csu/abi-note.o /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/init.o
echo 'csu/elf-init.oS' > /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/stamp.oST
mv -f /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/stamp.oST /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/stamp.oS
gcc -nostdlib -nostartfiles -r -o /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/gcrt1.o /tmp/nix-build-glibc-2.26-131.drv-0/build/csu/Scrt1.o /tmp$
nix-build-glibc-2.26-131.drv-0/build/csu/gmon-start.os
In file included from ../include/errno.h:25:0,
                 from libc-tls.c:19:
libc-tls.c: In function '__libc_setup_tls':
../sysdeps/x86_64/nptl/tls.h:149:33: error: '__NR_arch_prctl' undeclared (first use in this function)
      : "0" ((unsigned long int) __NR_arch_prctl),        \
                                 ^
libc-tls.c:188:25: note: in expansion of macro 'TLS_INIT_TP'
   const char *lossage = TLS_INIT_TP ((char *) tlsblock + tcb_offset);
                         ^
../sysdeps/x86_64/nptl/tls.h:149:33: note: each undeclared identifier is reported only once for each function it appears in
      : "0" ((unsigned long int) __NR_arch_prctl),        \
                                 ^
libc-tls.c:188:25: note: in expansion of macro 'TLS_INIT_TP'
   const char *lossage = TLS_INIT_TP ((char *) tlsblock + tcb_offset);
                         ^
../o-iterator.mk:9: recipe for target '/tmp/nix-build-glibc-2.26-131.drv-0/build/csu/libc-tls.o' failed
make[2]: *** [/tmp/nix-build-glibc-2.26-131.drv-0/build/csu/libc-tls.o] Error 1
```

This is probably caused by the configure step not properly detecting the host and build platform (should be armv7l or the like):
```
configuring                                                                                              
configure flags: --disable-static --prefix=/nix/store/qxmqk92iidd9ym6dws2l4zvxd95h8vg6-glibc-2.26-131 --bindir=/nix/store/lcm7wfhg55wsc5c90yqiw65zi
9awlvyn-glibc-2.26-131-bin/bin --sbindir=/nix/store/lcm7wfhg55wsc5c90yqiw65zi9awlvyn-glibc-2.26-131-bin/sbin --includedir=/nix/store/nl7jkgkdayszk6
schjv5g0d8g43glx3p-glibc-2.26-131-dev/include --oldincludedir=/nix/store/nl7jkgkdayszk6schjv5g0d8g43glx3p-glibc-2.26-131-dev/include --mandir=/nix/
store/lcm7wfhg55wsc5c90yqiw65zi9awlvyn-glibc-2.26-131-bin/share/man --infodir=/nix/store/lcm7wfhg55wsc5c90yqiw65zi9awlvyn-glibc-2.26-131-bin/share/
info --docdir=/nix/store/qxmqk92iidd9ym6dws2l4zvxd95h8vg6-glibc-2.26-131/share/doc/glibc --libdir=/nix/store/qxmqk92iidd9ym6dws2l4zvxd95h8vg6-glibc
-2.26-131/lib --libexecdir=/nix/store/qxmqk92iidd9ym6dws2l4zvxd95h8vg6-glibc-2.26-131/libexec --localedir=/nix/store/qxmqk92iidd9ym6dws2l4zvxd95h8v
g6-glibc-2.26-131/share/locale -C --enable-add-ons --enable-obsolete-nsl --enable-obsolete-rpc --sysconfdir=/etc --enable-stackguard-randomization
--with-headers=/nix/store/1b203356p7g6b48v6m0dh5ibdk31gwjv-linux-headers-4.15/include --disable-profile --enable-kernel=3.2.0
configure: creating cache config.cache                        
checking build system type... x86_64-pc-linux-gnu                 
checking host system type... x86_64-pc-linux-gnu
```


### Steps to reproduce

`nix-build -A glibc` on an armv7l-linux host.

## Technical details

I'm trying to bootstrap a new Exynos5422 system, so this I can't even run `nix-info` yet. I have gotten the same result on aarch64 hosts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39697
