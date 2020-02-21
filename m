From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Fri, 21 Feb 2020 09:07:29 +0000
Message-ID: <80702.c589564133@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-589564133
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be the case that it does not find your opengl driver.
The same version works on my system (TM).

```
$ alacritty  --version
alacritty 0.4.1
```

First of all verify that alacritty finds your opengl driver.

```
╭─[~]
╰─ % strace -f -o /tmp/alacritty alacritty

╭─[~]
╰─ % grep opengl /tmp/alacritty
12661 openat(AT_FDCWD, "/run/opengl-driver/share/glvnd/egl_vendor.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 7
12661 openat(AT_FDCWD, "/run/opengl-driver/share/glvnd/egl_vendor.d/50_mesa.json", O_RDONLY) = 7
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/tls/haswell/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/tls/haswell/x86_64", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/tls/haswell/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/tls/haswell", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/tls/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/tls/x86_64", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/tls/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/tls", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/haswell/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/haswell/x86_64", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/haswell/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/haswell", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/x86_64/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 stat("/run/opengl-driver/lib/x86_64", 0x7ffdff5fd160) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/libGLX_mesa.so.0", O_RDONLY|O_CLOEXEC) = 7
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/dri/tls/i965_dri.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
12661 openat(AT_FDCWD, "/run/opengl-driver/lib/dri/i965_dri.so", O_RDONLY|O_CLOEXEC) = 8
```
