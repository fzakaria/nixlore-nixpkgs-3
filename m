From: "kalsan" <kalsan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fatal error: gnu/stubs-soft.h: No such file or directory (Raspberry Pi 3, Raspbian)
Date: Mon, 14 May 2018 14:25:05 +0000
Message-ID: <40502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40502
X-GitHub-Login: kalsan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The installation of the test program `hello` fails in Raspbian due to the error: `fatal error: gnu/stubs-soft.h`

It's very likely that I'm doing something wrong. I'm new to nix and experimenting with it.

### Steps to reproduce

Raspberry Pi 3 runnig Raspbian. Clone the git repo of nix, install in single user mode. Run `nix-env -i --option require-sigs false hello`. Since it's an ARM device, everything is compiled from scratch. However, the build fails.
```
In file included from /nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/features.h:452:0,                                                                                                      
                 from /nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/bits/libc-header-start.h:33,                                                                                           
                 from /nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/stdio.h:27,    
                 from ../../../gcc-7.3.0/libgcc/../gcc/tsystem.h:87,                                    
                 from ../../../gcc-7.3.0/libgcc/libgcc2.c:27:                                           
/nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/gnu/stubs.h:7:11: fatal error: gnu/stubs-soft.h: No such file or directory                                                                   
 # include <gnu/stubs-soft.h>                                                                           
           ^~~~~~~~~~~~~~~~~~                                                                           
compilation terminated.                                                                                 
compilation terminated.                                                                                 
compilation terminated.                                                                                 
compilation terminated.                                                                                 
make[3]: *** [Makefile:491: _ucmpdi2.o] Error 1                                                         
make[3]: *** Waiting for unfinished jobs....                                                           
make[3]: *** [Makefile:491: _muldi3.o] Error 1                                                          
make[3]: *** [Makefile:491: _negdi2.o] Error 1                                                          
make[3]: *** [Makefile:491: _cmpdi2.o] Error 1                                                       
make[3]: Leaving directory '/tmp/nix-build-gcc-7.3.0.drv-0/build/armv7l-unknown-linux-gnueabihf/libgcc' 
make[2]: *** [Makefile:17194: all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/tmp/nix-build-gcc-7.3.0.drv-0/build'                                       
make[1]: *** [Makefile:21249: stage1-bubble] Error 2
make[1]: Leaving directory '/tmp/nix-build-gcc-7.3.0.drv-0/build'                                   
make: *** [Makefile:21570: bootstrap] Error 2                       
builder for '/nix/store/sa72hz1spci07w3zhw8csfidaidwrz2r-gcc-7.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/n59nvahx2bhs57vs4ypdnqs93qdchd2x-bootstrap-stage4-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/570xv883bc7k9n4k6f0s0jyjvm72vhp3-stdenv-linux.drv': 1 dependencies couldn't be built             
cannot build derivation '/nix/store/z58kb33hyfa14g2bayk18xfxj4qpg4yg-hello-2.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z58kb33hyfa14g2bayk18xfxj4qpg4yg-hello-2.10.drv' failed   
```
### Technical details

`nix-shell -p nix-info --run "nix-info -m" --option require-sigs false` fails for the same reason as follows:
```
make[3]: *** [Makefile:491: _cmpdi2.o] Error 1
In file included from /nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/features.h:452:0,
                 from /nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/stdio.h:27,
                 from ../../../gcc-7.3.0/libgcc/../gcc/tsystem.h:87,
                 from ../../../gcc-7.3.0/libgcc/libgcc2.c:27:
/nix/store/pbgi3592j4b8dk6sg5x1cbn02dyl4phb-glibc-2.27-dev/include/gnu/stubs.h:7:11: fatal error: gnu/stubs-soft.h: No such file or directory
 # include <gnu/stubs-soft.h>
           ^~~~~~~~~~~~~~~~~~
compilation terminated.
make[3]: *** [Makefile:491: _ucmpdi2.o] Error 1
make[3]: Leaving directory '/tmp/nix-build-gcc-7.3.0.drv-0/build/armv7l-unknown-linux-gnueabihf/libgcc'
make[2]: *** [Makefile:17194: all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/tmp/nix-build-gcc-7.3.0.drv-0/build'
make[1]: *** [Makefile:21249: stage1-bubble] Error 2
make[1]: Leaving directory '/tmp/nix-build-gcc-7.3.0.drv-0/build'
make: *** [Makefile:21570: bootstrap] Error 2
builder for '/nix/store/sa72hz1spci07w3zhw8csfidaidwrz2r-gcc-7.3.0.drv' failed with exit code 2
cannot build derivation '/nix/store/n59nvahx2bhs57vs4ypdnqs93qdchd2x-bootstrap-stage4-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7iji15qa2jrh2j9hzv32v0qrxb0kifdk-gcc-wrapper-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mg2hn4b66g6v6xk9v60zvc2pgsp5bmg0-perl-5.24.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/570xv883bc7k9n4k6f0s0jyjvm72vhp3-stdenv-linux.drv': 1 dependencies couldn't be built
error: build of '/nix/store/570xv883bc7k9n4k6f0s0jyjvm72vhp3-stdenv-linux.drv', '/nix/store/74lr5xacqij73cs5d8gsx2iwf35gsrgh-nix-info.drv', '/nix/store/a94y3z6v8kinflvkfih2czsscg91pk08-bash-4.4-p19.drv', '/nix/store/pk7415g05n8z4k52ak6myldyq07xbza3-bash-4.4-p19.drv' failed

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40502
