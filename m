From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: fix glew paths
Date: Tue, 17 Oct 2017 20:24:24 +0000
Message-ID: <30515.c337359192@nixpkgs.nixlore.dev>
In-Reply-To: <30515@nixpkgs.nixlore.dev>
References: <30515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30515#issuecomment-337359192
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Well, OpenGL 4.2 was an example.

If I'm building `opensubdiv` with the current nixpkgs, I got this log:

```
...
-- Found GLEW: /nix/store/dxsxz9bh2n945viqpy82bx6m02ld1x46-glew-2.0.0-bin/include
...
CMake Warning at CMakeLists.txt:413 (message):
  OpenGL 4.2 was not found : support for GLSL transform feedback kernels will
  be disabled in Osd.  If you have an OpenGL SDK installed (version 4.2 or
  above), please refer to the FindOpenGL.cmake shared module in your cmake
  installation.


CMake Warning at CMakeLists.txt:428 (message):
  OpenGL 4.3 was not found : support for GLSL compute shader kernels will be
  disabled in Osd.  If you have an OpenGL SDK installed (version 4.3 or
  above), please refer to the FindOpenGL.cmake shared module in your cmake
  installation.
```

Observe how it complains about OpenGL 4.2 and 4.3 not enabled. See also how it has found `GLEW` in a totally wrong path:

```
$ ls /nix/store/dxsxz9bh2n945viqpy82bx6m02ld1x46-glew-2.0.0-bin/include
ls: cannot access '/nix/store/dxsxz9bh2n945viqpy82bx6m02ld1x46-glew-2.0.0-bin/include': No such file or directory
```

On the other hand, building with the fix:

```
...
-- Found GLEW: /nix/store/brs5lckc7rwq2njrlsqz0w9585xfjf4y-glew-2.0.0-dev/include
...
```

There is no error about OpenGL being disable AND the GLEW path is correct:

```
$ ls /nix/store/brs5lckc7rwq2njrlsqz0w9585xfjf4y-glew-2.0.0-dev/include
GL
```

But simply, we can check what's inside `glew` and `glew.dev`:

```
$ nix-build -A glew
/nix/store/dxsxz9bh2n945viqpy82bx6m02ld1x46-glew-2.0.0-bin
$ ls /nix/store/dxsxz9bh2n945viqpy82bx6m02ld1x46-glew-2.0.0-bin
bin
$ nix-build -A glew.dev
/nix/store/brs5lckc7rwq2njrlsqz0w9585xfjf4y-glew-2.0.0-dev
$ ls /nix/store/brs5lckc7rwq2njrlsqz0w9585xfjf4y-glew-2.0.0-dev
include  lib  nix-support
```
