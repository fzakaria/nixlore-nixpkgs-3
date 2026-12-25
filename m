From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gfxstream
Date: Fri, 25 Dec 2026 12:30:44 +0000
Message-ID: <607201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607201
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Attempt to build gfxstream via `nix build .#gfxstream` or `nix-build -A gfxstream` on Darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358206069

### Relevant log output

```console
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.m:139:36: warning: 'NSOpenGLProfileVersion4_1Core' is deprecated: first deprecated in macOS 10.14 - OpenGL API deprecated; please use Metal and MetalKit.  (Define GL_SILENCE_DEPRECATION to silence these warnings.) [-Wdeprecated-declarations]
  139 |     if (sWantedCoreProfileLevel == NSOpenGLProfileVersion4_1Core) {
      |                                    ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:107:5: note: 'NSOpenGLProfileVersion4_1Core' has been explicitly marked deprecated here
  107 |     NSOpenGLProfileVersion4_1Core    NS_OPENGL_ENUM_DEPRECATED(10.10, 10.14) = 0x4100    /* choose an OpenGL 4.1 Core Implementation      */
      |     ^
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.m:141:43: warning: 'NSOpenGLProfileVersion3_2Core' is deprecated: first deprecated in macOS 10.14 - OpenGL API deprecated; please use Metal and MetalKit.  (Define GL_SILENCE_DEPRECATION to silence these warnings.) [-Wdeprecated-declarations]
  141 |     } else if (sWantedCoreProfileLevel == NSOpenGLProfileVersion3_2Core) {
      |                                           ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:106:5: note: 'NSOpenGLProfileVersion3_2Core' has been explicitly marked deprecated here
  106 |     NSOpenGLProfileVersion3_2Core    NS_OPENGL_ENUM_DEPRECATED(10.7, 10.14)  = 0x3200,   /* choose an OpenGL 3.2 Core Implementation      */
      |     ^
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.m:75:43: warning: unused variable 'attrs16_1' [-Wunused-const-variable]
   75 | static const NSOpenGLPixelFormatAttribute attrs16_1[] =
      |                                           ^~~~~~~~~
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.m:82:37: warning: unused variable 'attrs16_2' [-Wunused-variable]
   82 | static NSOpenGLPixelFormatAttribute attrs16_2[] =
      |                                     ^~~~~~~~~
66 warnings generated.
[80/175] Compiling Objective-C object host/gl/glestranslator/EGL/libegl_translator.a.p/MacNative.m.o
FAILED: [code=1] host/gl/glestranslator/EGL/libegl_translator.a.p/MacNative.m.o 
clang -Ihost/gl/glestranslator/EGL/libegl_translator.a.p -Ihost/gl/glestranslator/EGL -I../host/gl/glestranslator/EGL -I../include -I../host/gl/glestranslator/include -Ihost/apigen-codec-common -I../host/apigen-codec-common -I../gl-host-common/include -Ihost -I../host -I/nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include -I/nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/host-common -I/nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/snapshot -fdiagnostics-color=always -Wall -Winvalid-pch -MD -MQ host/gl/glestranslator/EGL/libegl_translator.a.p/MacNative.m.o -MF host/gl/glestranslator/EGL/libegl_translator.a.p/MacNative.m.o.d -o host/gl/glestranslator/EGL/libegl_translator.a.p/MacNative.m.o -c ../host/gl/glestranslator/EGL/MacNative.m
In file included from ../host/gl/glestranslator/EGL/MacNative.m:20:
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.h:21:7: warning: 'NSOpenGLPixelFormatAttribute' is deprecated: first deprecated in macOS 10.14 - OpenGL API deprecated; please use Metal and MetalKit.  (Define GL_SILENCE_DEPRECATION to silence these warnings.) [-Wdeprecated-declarations]
   21 | const NSOpenGLPixelFormatAttribute* const* getPixelFormatsAttributes(int* size);
      |       ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:101:18: note: 'NSOpenGLPixelFormatAttribute' has been explicitly marked deprecated here
  101 | typedef uint32_t NSOpenGLPixelFormatAttribute NS_OPENGL_DEPRECATED(10.0, 10.14);
      |                  ^
In file included from ../host/gl/glestranslator/EGL/MacNative.m:20:
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.h:23:26: warning: 'NSOpenGLPixelFormatAttribute' is deprecated: first deprecated in macOS 10.14 - OpenGL API deprecated; please use Metal and MetalKit.  (Define GL_SILENCE_DEPRECATION to silence these warnings.) [-Wdeprecated-declarations]
   23 | void setCoreProfileLevel(NSOpenGLPixelFormatAttribute level);
      |                          ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:101:18: note: 'NSOpenGLPixelFormatAttribute' has been explicitly marked deprecated here
  101 | typedef uint32_t NSOpenGLPixelFormatAttribute NS_OPENGL_DEPRECATED(10.0, 10.14);
      |                  ^
In file included from ../host/gl/glestranslator/EGL/MacNative.m:20:
../host/gl/glestranslator/EGL/MacPixelFormatsAttribs.h:25:7: warning: 'NSOpenGLPixelFormatAttribute' is deprecated: first deprecated in macOS 10.14 - OpenGL API deprecated; please use Metal and MetalKit.  (Define GL_SILENCE_DEPRECATION to silence these warnings.) [-Wdeprecated-declarations]
   25 | const NSOpenGLPixelFormatAttribute* const getLegacyProfileAttributes();
      |       ^
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h:101:18: note: 'NSOpenGLPixelFormatAttribute' has been explicitly marked deprecated here
--
   38 | typedef struct {} MultiDisplayPageChangeEvent;
      |         ^
1 warning generated.
[88/175] Compiling C++ object host/gl/libgl_server.a.p/ColorBufferGl.cpp.o
In file included from ../host/gl/ColorBufferGl.cpp:16:
In file included from ../host/gl/ColorBufferGl.h:35:
In file included from ../include/render-utils/Renderer.h:22:
In file included from /nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/snapshot/snapshot/common.h:19:
In file included from /nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/snapshot/snapshot/interface.h:21:
/nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/host-common/host-common/window_agent.h:38:9: warning: empty struct has size 0 in C, size 1 in C++ [-Wextern-c-compat]
   38 | typedef struct {} MultiDisplayPageChangeEvent;
      |         ^
1 warning generated.
[89/175] Compiling C++ object host/gl/libgl_server.a.p/EmulatedEglContext.cpp.o
In file included from ../host/gl/EmulatedEglContext.cpp:26:
In file included from /nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/host-common/host-common/misc.h:18:
/nix/store/ww7p0mj0s0a6xbl4aihsyj6iixny4ja8-aemu-0.1.2/include/aemu/host-common/host-common/window_agent.h:38:9: warning: empty struct has size 0 in C, size 1 in C++ [-Wextern-c-compat]
   38 | typedef struct {} MultiDisplayPageChangeEvent;
      |         ^
1 warning generated.
ninja: build stopped: subcommand failed.
```

### Additional context

Appears to only be happening on Darwin

### System metadata

```
fetching path input 'path:/nix/store/a1mvk9wkgxxx55clbfwjjavdwq8h1yw9-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/qyxaxq3il8bqzx23rfhimwm5jvgjqrg1-lix-2.95.4/share`
 - nixpkgs: `/nix/store/a1mvk9wkgxxx55clbfwjjavdwq8h1yw9-source`
```

### Notify maintainers

Maintainer is not longer on GitHub: https://github.com/qyliss 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607201
