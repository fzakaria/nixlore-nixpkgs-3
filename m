From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable (vimNox) failing on darwin
Date: Thu, 04 Jun 2015 00:21:18 +0000
Message-ID: <8164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8164
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to install vim_configurable but am hitting an error. I am running nix 1.9pre on osx 10.10. The last bit of the install:

```
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/memline.o memline.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/menu.o menu.c
31 warnings generated.
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/message.o message.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/misc1.o misc1.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/misc2.o misc2.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/move.o move.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/mbyte.o mbyte.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/normal.o normal.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/ops.o ops.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/option.o option.c
clang -c -I. -Iproto -DHAVE_CONFIG_H   -DMACOS_X_UNIX -no-cpp-precomp -I/usr/local/include  -g -O2 -D_FORTIFY_SOURCE=1       -o objects/os_unix.o os_unix.c
os_unix.c:833:46: warning: declaration of 'struct sigaltstack' will not be visible outside of this function [-Wvisibility]
        extern int sigaltstack __ARGS((const struct sigaltstack *ss, struct sigaltstack *oss));
                                                    ^
./os_unix.h:88:21: note: expanded from macro '__ARGS'
#  define __ARGS(x) x
                    ^
os_unix.c:833:13: error: conflicting types for 'sigaltstack'
        extern int sigaltstack __ARGS((const struct sigaltstack *ss, struct sigaltstack *oss));
                   ^
/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.10.sdk/usr/include/signal.h:87:5: note: previous declaration is here
int     sigaltstack(const stack_t * __restrict, stack_t * __restrict)  __DARWIN_ALIAS(sigaltstack);
        ^
1 warning and 1 error generated.
Makefile:2638: recipe for target 'objects/os_unix.o' failed
make[1]: *** [objects/os_unix.o] Error 1
make[1]: *** Waiting for unfinished jobs....
2 warnings generated.
make[1]: Leaving directory '/private/var/folders/8w/n_txhbn945j9gxp6bz2nhkhr0000gn/T/nix-build-vim_configurable-7.4.516.drv-0/nix_repository_manager/src'
Makefile:26: recipe for target 'first' failed
make: *** [first] Error 2
builder for ‘/nix/store/c81bhjpzxa9sngr33w3bis5465id0axz-vim_configurable-7.4.516.drv’ failed with exit code 2
error: build of ‘/nix/store/c81bhjpzxa9sngr33w3bis5465id0axz-vim_configurable-7.4.516.drv’ failed
```

Let me know if I can provide any more information. Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8164
