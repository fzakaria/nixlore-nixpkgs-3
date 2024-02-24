From: "cscorley" <cscorley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Sat, 24 Feb 2024 18:07:40 +0000
Message-ID: <32580.c1962441745@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-1962441745
X-GitHub-Login: cscorley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issues while working on a Tauri (webkitgtk) app I'm building and packaging as an AppImage.  The app built requires transparency.

Specifically, the error I was seeing was the EGL_BAD_PARAMETER one (among others, but can ignore those for now):

```
(process:210255): Gtk-WARNING **: 18:05:04.683: Locale not supported by C library.
        Using the fallback 'C' locale.
Fontconfig error: Cannot load default config file: No such file: (null)
Could not determine the accessibility bus address

(process:210276): Gtk-WARNING **: 18:05:05.077: Locale not supported by C library.
        Using the fallback 'C' locale.
MESA-LOADER: failed to open nouveau: /run/opengl-driver/lib/dri/nouveau_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
Failed to create GBM device for render device: /dev/dri/renderD128: No such file or directory
Cannot get default EGL display: EGL_BAD_PARAMETER
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
Fontconfig error: Cannot load default config file: No such file: (null)
```

Setting `WEBKIT_DISABLE_COMPOSITING_MODE=1` worked.  This gave me the idea to also start xcompmgr.

Starting `xcompmgr -n` before launching my AppImage worked.  I've confirmed xcompmgr method works for 3 systems when running the AppImage: my dev NixOS, an ArchLinux, and an Ubuntu 16.04.

Hoping this helps someone!
