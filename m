From: "cressie176" <cressie176@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa 8.0.5 fails to build
Date: Mon, 05 Oct 2015 21:34:07 +0000
Message-ID: <10246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10246
X-GitHub-Login: cressie176
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env --install mesa
warning: there are multiple derivations named ‘mesa-8.0.5’; using the first one
installing ‘mesa-8.0.5’
these derivations will be built:
  /nix/store/cxkjvnfb851pq6skdai7ykgnw906lgjw-mesa-8.0.5.drv
building path(s) ‘/nix/store/3aw0yppzn2ga1phvvxmppv4d19a1c8vx-mesa-8.0.5’
unpacking sources
unpacking source archive /nix/store/8jwm6ajv621wwik2ij2yy0d7lycnqnf4-MesaLib-8.0.5.tar.bz2
so

...

In file included from apple_visual.c:40:
In file included from //System/Library/Frameworks/OpenGL.framework/Headers/OpenGL.h:10:
//System/Library/Frameworks/OpenGL.framework/Headers/CGLDevice.h:19:49: error: expected ';' after top level declarator
typedef struct _cl_device_id *      cl_device_id OPENGL_AVAILABLE(10_10);
                                                ^
                                                ;
//System/Library/Frameworks/OpenGL.framework/Headers/CGLDevice.h:28:59: error: expected function body after function declarator
cl_device_id CGLGetDeviceFromGLRenderer(GLint rendererID) OPENGL_AVAILABLE(10_10);
                                                          ^
//System/Library/Frameworks/OpenGL.framework/Headers/OpenGLAvailability.h:10:32: note: expanded from macro 'OPENGL_AVAILABLE'
#define OPENGL_AVAILABLE(from) __OSX_AVAILABLE_STARTING(__MAC_##from, __IPHONE_NA)
                               ^
/nix/store/2darg9awng2xcfi94k4imgq0xd1j2xf5-MacOS_SDK-10.9/include/Availability.h:159:50: note: expanded from macro '__OSX_AVAILABLE_STARTING'
    #define __OSX_AVAILABLE_STARTING(_osx, _ios) __AVAILABILITY_INTERNAL##_osx
                                                 ^
<scratch space>:83:1: note: expanded from here
__AVAILABILITY_INTERNAL__MAC_10_10
^
15 warnings and 9 errors generated.
Makefile:80: recipe for target 'apple_glx_surface.o' failed
make[2]: *** [apple_glx_surface.o] Error 1
15 warnings and 11 errors generated.
Makefile:80: recipe for target 'apple_glx_context.o' failed
make[2]: *** [apple_glx_context.o] Error 1
15 warnings and 11 errors generated.
Makefile:80: recipe for target 'apple_visual.o' failed
make[2]: *** [apple_visual.o] Error 1
make[2]: Leaving directory '/private/var/folders/6x/_h5ntpbn3mz3099rcn861hy40000gn/T/nix-build-mesa-8.0.5.drv-0/Mesa-8.0.5/src/glx/apple'
Makefile:18: recipe for target 'subdirs' failed
make[1]: *** [subdirs] Error 1
make[1]: Leaving directory '/private/var/folders/6x/_h5ntpbn3mz3099rcn861hy40000gn/T/nix-build-mesa-8.0.5.drv-0/Mesa-8.0.5/src'
Makefile:11: recipe for target 'default' failed
make: *** [default] Error 1
builder for ‘/nix/store/cxkjvnfb851pq6skdai7ykgnw906lgjw-mesa-8.0.5.drv’ failed with exit code 2
error: build of ‘/nix/store/cxkjvnfb851pq6skdai7ykgnw906lgjw-mesa-8.0.5.drv’ failed
```
My first time using nix so could easily be something I'm doing wrong. I'm running OSX Yosemite 10.10.5 (14F27). Any help appreciated

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10246
