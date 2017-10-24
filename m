From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa-noglu-17.1.8-drivers: segfault in i915_dri.so
Date: Tue, 24 Oct 2017 11:37:45 +0000
Message-ID: <30758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30758
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

several applications (shotcut, mpv (when fullscreen in xmonad), qutebrowser (with --backend webengine), glxgears) segfault at 0x00007f9cedecb72a in calculate_vertex_layout () from /run/opengl-driver/lib/dri/i915_dri.so

This happens on both a x86_64 workstation and a i686 laptop.

/run/opengl-driver/lib/dri/i915_dri.so is a softlink to gallium_dri.so, which is in mesa-noglu-17.1.8-drivers.

Hardware:

`VGA compatible controller [0300]: Intel Corporation 82G33/G31 Express Integrated Graphics Controller [8086:29c2] (rev 10)`

### Steps to reproduce
```
$ nix-shell -p glxinfo --run glxgears
[...]
Segmentation fault
```
Backtrace:
```
#0  0x00007f6eca07072a in calculate_vertex_layout () from /run/opengl-driver/lib/dri/i915_dri.so
#1  0x00007f6eca070bf6 in i915_update_derived () from /run/opengl-driver/lib/dri/i915_dri.so
#2  0x00007f6eca063f7a in i915_clear_render () from /run/opengl-driver/lib/dri/i915_dri.so
#3  0x00007f6ec9daa891 in st_Clear () from /run/opengl-driver/lib/dri/i915_dri.so
#4  0x00000000004026be in draw ()
#5  0x0000000000401e58 in main ()

```

## Technical details

* System: NixOS 17.09.1919.6698e68aee (Hummingbird)
* Nix version: 1.11.15
* Nixpkgs version: 17.09.1919.6698e68aee
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30758
