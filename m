From: "kolen" <kolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?glew_does_not_build_on_OS_X_=E2=80=94_ld:_framework_not_found_O?= =?utf-8?q?penGL?=
Date: Sat, 16 Apr 2016 23:50:22 +0000
Message-ID: <14769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14769
X-GitHub-Login: kolen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`glew` does not build on OS X
`OpenGL` framework is not available in build environment
### Steps to reproduce

`nix-shell -p glew`

```
these derivations will be built:
  /nix/store/c0qwfdc1cr7pj9d60sc2i27756xs9b9r-glew-1.13.0.drv
building path(s) ‘/nix/store/dkzhym9gni15qhx1jxkyj4qcldpnwmm2-glew-1.13.0’
unpacking sources
unpacking source archive /nix/store/lm1ymsg2gkhhp7hc55zjcqlrd37kfnk4-glew-1.13.0.tgz
source root is glew-1.13.0
setting SOURCE_DATE_EPOCH to timestamp 1439207242 of file glew-1.13.0/src/visualinfo.c
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/0nnmy8a9pznminf95jyxiwlqgz3wk1xf-bash-4.3-p42/bin/bash   all 
cc -DGLEW_NO_GLU -DGLEW_BUILD -O2 -Wall -W -Iinclude -dynamic -fno-common -ansi -pedantic -fPIC  -o tmp/darwin/default/shared/glew.o -c src/glew.c
cc -dynamiclib -install_name /usr/lib/libGLEW.1.13.0.dylib -current_version 1.13.0 -compatibility_version 1.13 -o lib/libGLEW.1.13.0.dylib tmp/darwin/default/shared/glew.o  -framework OpenGL 
ld: framework not found OpenGL
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:118: recipe for target 'lib/libGLEW.1.13.0.dylib' failed
make: *** [lib/libGLEW.1.13.0.dylib] Error 1
builder for ‘/nix/store/c0qwfdc1cr7pj9d60sc2i27756xs9b9r-glew-1.13.0.drv’ failed with exit code 2
error: build of ‘/nix/store/c0qwfdc1cr7pj9d60sc2i27756xs9b9r-glew-1.13.0.drv’ failed
/Users/kolen/.nix-profile/bin/nix-shell: failed to build all dependencies
```
## Technical details
- System: Mac OS X 10.11.4
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre80183.551296a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14769
