From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyrus-sasl doesnt cross compile
Date: Sun, 18 Nov 2018 03:36:11 +0000
Message-ID: <50539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50539
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cyrus sasl doesnt cross compile on build x86_64-linux, host armv6l-linux.
``` 9982 [nix-shell:~/pi/cyrus-sasl-2.1.26]$ make -j8
  9983 make  all-recursive
  9984 make[1]: Entering directory '/home/void/pi/cyrus-sasl-2.1.26'
  9985 Making all in include
  9986 make[2]: Entering directory '/home/void/pi/cyrus-sasl-2.1.26/include'
  9987 armv6l-unknown-linux-gnueabihf-gcc -DHAVE_CONFIG_H -I. -I..   -DOBSOLETE_CRAM_ATTR\
       =1  -Wall -W -g -O2 -MT makemd5.o -MD -MP -MF .deps/makemd5.Tpo -c -o makemd5.o ma\
       kemd5.c
  9988 mv -f .deps/makemd5.Tpo .deps/makemd5.Po
  9989 /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash ../libtool   --m\
       ode=link armv6l-unknown-linux-gnueabihf-gcc  -Wall -W -g -O2   -o makemd5 makemd5.\
       o  -lresolv
  9990 mkdir .libs
  9991 armv6l-unknown-linux-gnueabihf-gcc -Wall -W -g -O2 -o makemd5 makemd5.o -lresolv
  9992 rm -f md5global.h
  9993 ./makemd5 md5global.h
  9994 /nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash: ./makemd5: cann\
       ot execute binary file: Exec format error
  9995 make[2]: *** [Makefile:649: md5global.h] Error 126
  9996 make[2]: Leaving directory '/home/void/pi/cyrus-sasl-2.1.26/include'
  9997 make[1]: *** [Makefile:457: all-recursive] Error 1
  9998 make[1]: Leaving directory '/home/void/pi/cyrus-sasl-2.1.26'
  9999 make: *** [Makefile:364: all] Error 2
```
### Steps to reproduce
```nix-shell -E 'let pkgs = import <nixpkgs> { crossSystem = { system = "armv6l-linux"; }; }; in pkgs.stdenv.mkDerviation { name = "foo"; }'```
unzip cyrus-sasl-2.1.26, then,
```configure $configureFlags && make -j8```
## Technical details
The following link has a patch to solve makemd5 problem.

http://buildroot-busybox.2317881.n4.nabble.com/Cross-compiling-Cyrus-in-Buildroot-td1281.html
```$ nix-shell -p nix-info --run "nix-info -m"
  9992  - system: `"x86_64-linux"`
  9993  - host os: `Linux 4.14.79, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
  9994  - multi-user?: `yes`
  9995  - sandbox: `yes`
  9996  - version: `nix-env (Nix) 2.1.3`
  9997  - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
  9998  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50539
