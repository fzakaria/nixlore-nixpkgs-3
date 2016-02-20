From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages.OpenGLRaw` fails to compile on darwin
Date: Sat, 20 Feb 2016 13:09:26 +0000
Message-ID: <13151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13151
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs $ nix-build --version
nix-build (Nix) 1.10
nixpkgs $ git rev-parse HEAD
b2b15113530964fc3c8bef23b41bfb8eabf3a112
nixpkgs $ uname -a
Darwin Utkus-MacBook-Pro.local 15.3.0 Darwin Kernel Version 15.3.0: Thu Dec 10 18:40:58 PST 2015; root:xnu-3248.30.4~1/RELEASE_X86_64 x86_64
nixpkgs $ nix-build -A pkgs.haskellPackages.OpenGLRaw
...
[532 of 534] Compiling Graphics.GL.Version21 ( src/Graphics/GL/Version21.hs, dist/build/Graphics/GL/Version21.o )
[533 of 534] Compiling Graphics.GL.Compatibility45 ( src/Graphics/GL/Compatibility45.hs, dist/build/Graphics/GL/Compatibility45.o )
[534 of 534] Compiling Graphics.GL      ( src/Graphics/GL.hs, dist/build/Graphics/GL.o )

cbits/HsOpenGLRaw.c:122:43:
     warning: passing 'const char *' to parameter of type 'const GLubyte *' (aka 'const unsigned char *') converts between pointers to integer types with different sign [-Wpointer-sign]
        return ((PFNGLXGETPROCADDRESSARB)gpa)(name);
                                              ^~~~
1 warning generated.

cbits/HsOpenGLRaw.c:122:43:
     warning: passing 'const char *' to parameter of type 'const GLubyte *' (aka 'const unsigned char *') converts between pointers to integer types with different sign [-Wpointer-sign]
        return ((PFNGLXGETPROCADDRESSARB)gpa)(name);
                                              ^~~~
1 warning generated.
ld: framework not found OpenGL
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
builder for ‘/nix/store/r84x8c9m3hrzrh9gis5mw6pq5infd5zn-OpenGLRaw-3.1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/r84x8c9m3hrzrh9gis5mw6pq5infd5zn-OpenGLRaw-3.1.0.0.drv’ failed
```

I don't have Xcode installed. I don't know if I should have it.

cc @peti @pikajude

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13151
