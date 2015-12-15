From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to open fglrx_dri.so
Date: Tue, 15 Dec 2015 13:30:51 +0000
Message-ID: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing the AMD Catalyst driver (fglrx) in NixOS 15.09 by setting `services.xserver.videoDrivers = [ "ati_unfree" ];`, direct rendering is not enabled. Details are:

```
$ LIBGL_DEBUG=verbose glxinfo | grep direct
libGL: AtiGetClientDriverName: 15.20.3 fglrx (screen 0)
libGL error: OpenDriver: failed to open /usr/X11R6/lib64/modules/dri/fglrx_dri.so, error[/usr/X11R6/lib64/modules/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
libGL error: OpenDriver: failed to open /usr/lib64/dri/fglrx_dri.so, error[/usr/lib64/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
libGL error: OpenDriver: failed to open /run/opengl-driver/lib/dri/fglrx_dri.so, error[libstdc++.so.6: cannot open shared object file: No such file or directory]
libGL error: OpenDriver: failed to open /usr/lib/dri/fglrx_dri.so, error[/usr/lib/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
libGL error: OpenDriver: failed to open /usr/X11R6/lib32/modules/dri/fglrx_dri.so, error[/usr/X11R6/lib32/modules/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
libGL error: OpenDriver: failed to open /usr/lib32/dri/fglrx_dri.so, error[/usr/lib32/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
libGL error: dlopen fglrx_dri.so failed
direct rendering: No (If you want to find out why, try setting LIBGL_DEBUG=verbose)
```

The [AMD Catalyst Arch wiki section for this "failed to open fglrx_dri.so" error](https://wiki.archlinux.org/index.php/AMD_Catalyst#Failed_to_open_fglrx_dri.so) says to create symlinks for the missing requested paths, which I suppose might be a workaround, but really shouldn't Nix be taking care of this?

On the other hand, `/run/opengl-driver/lib/dri/fglrx_dri.so` does actually exist, so maybe the error is with finding `libstdc++.so.6`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11740
