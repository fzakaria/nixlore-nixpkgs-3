From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android and related cross fixes
Date: Sat, 02 Mar 2019 16:34:12 +0000
Message-ID: <56197.c468936314@nixpkgs.nixlore.dev>
In-Reply-To: <56197@nixpkgs.nixlore.dev>
References: <56197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56197#issuecomment-468936314
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the hope of not just producing noise: It seems that even with these changes, SDL (the C-library, independent of Haskell) does not cross-build, unless I am invoking it in a wrong way:
```
$ nix-build -A pkgsCross.aarch64-android-prebuilt.SDL
…
libtool: compile:  aarch64-unknown-linux-android-gcc -g -O2 -I./include -D_GNU_SOURCE=1 -fvisibility=hidden -DHAVE_LINUX_VERSION_H -Wall -c ./src/video/fbcon/SDL_fbelo.c  -fPIC -DPIC -o build/.libs/SDL_fbelo.o
In file included from ./src/video/fbcon/SDL_fb3dfx.c:26:
In file included from ./src/video/fbcon/SDL_fb3dfx.h:26:
In file included from ./src/video/fbcon/SDL_fbvideo.h:33:
In file included from ./src/video/fbcon/../SDL_sysvideo.h:37:
./include/SDL_opengl.h:116:9: warning: 'GL_GLEXT_VERSION' macro redefined [-Wmacro-redefined]
#define GL_GLEXT_VERSION 29
        ^
/usr/include/GL/glext.h:54:9: note: previous definition is here
#define GL_GLEXT_VERSION 20180725
        ^
In file included from ./src/video/fbcon/SDL_fbelo.c:29:
In file included from ./src/video/fbcon/SDL_fbvideo.h:33:
In file included from ./src/video/fbcon/../SDL_sysvideo.h:37:
./include/SDL_opengl.h:116:9: warning: 'GL_GLEXT_VERSION' macro redefined [-Wmacro-redefined]
#define GL_GLEXT_VERSION 29
        ^
/usr/include/GL/glext.h:54:9: note: previous definition is here
#define GL_GLEXT_VERSION 20180725
        ^
./src/video/fbcon/SDL_fbelo.c:221:2: error: invalid output constraint '=c' in asm
        FD_ZERO(&readfds);
        ^
/usr/include/sys/select.h:88:26: note: expanded from macro 'FD_ZERO'
#define FD_ZERO(fdsetp)         __FD_ZERO (fdsetp)
                                ^
/usr/include/bits/select.h:37:8: note: expanded from macro '__FD_ZERO'
                          : "=c" (__d0), "=D" (__d1)                          \
                            ^
1 warning and 1 error generated.
make: *** [build-deps:1070: build/SDL_fbelo.lo] Error 1
make: *** Waiting for unfinished jobs....
1 warning generated.
builder for '/nix/store/s92r33vfbpva297wq5aiawnl8f5g676b-SDL-1.2.15-aarch64-unknown-linux-android.drv' failed with exit code 2
error: build of '/nix/store/s92r33vfbpva297wq5aiawnl8f5g676b-SDL-1.2.15-aarch64-unknown-linux-android.drv' failed
```
