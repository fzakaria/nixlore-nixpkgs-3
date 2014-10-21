From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to load driver: nouveau_dri.so
Date: Tue, 21 Oct 2014 08:09:57 +0000
Message-ID: <4606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4606
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm using Nix on Debian Wheezy. I just installed `cool-old-term` using Nix, but when I run the software I get the following error:

```
libGL error: dlopen /run/opengl-driver/lib/dri/nouveau_dri.so failed (libffi.so.5: cannot open shared object file: No such file or directory)
libGL error: unable to load driver: nouveau_dri.so
libGL error: driver pointer missing
libGL error: failed to load driver: nouveau
```

Then I have a lot of errors like this during the program execution:

```
QOpenGLShaderProgram::uniformLocation( qt_Matrix ): shader program is not linked
QOpenGLShaderProgram: could not create shader program
QOpenGLShader: could not create shader
QOpenGLShader: could not create shader
shader compilation failed: 
""
```

And all I have is a black screen in the program window.

I tried to symlink `/run/opengl-driver/lib/dri/nouveau_dri.so` to `/usr/lib/x86_64-linux-gnu/dri/nouveau_dri.so` (the actual location on my system), but it did change nothing.

I copied the latter file to the `/run` location and I now have the following:

```
libGL error: dlopen /run/opengl-driver/lib/dri/nouveau_dri.so failed (/run/opengl-driver/lib/dri/nouveau_dri.so: failed to map segment from shared object: Operation not permitted)
```

Looks like it's because my `/run` is mounted with `noexec`. So I run `mount -o remount,exec /run`, and I now have (again) this error:

```
libGL error: dlopen /run/opengl-driver/lib/dri/nouveau_dri.so failed (libffi.so.5: cannot open shared object file: No such file or directory)
```

Though, `libffi.so.5` is properly linked to `/usr/lib/x86_64-linux-gnu/libffi.so.5` (according to `ldd`).

And finally:

```
 ldd /usr/lib/x86_64-linux-gnu/libffi.so.5 
    linux-vdso.so.1 =>  (0x00007fff5f3eb000)
    libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007fe8b2cc9000)
    /lib64/ld-linux-x86-64.so.2 (0x00007fe8b326e000)
```

What can I do? Is this kind of driver dependency is only meant to work with NixOs, and not Nix on any Linux distro?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4606
