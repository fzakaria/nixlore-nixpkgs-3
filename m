From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Fri, 18 Dec 2015 19:34:01 +0000
Message-ID: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to fix #11740. I am on 15.09 stable. After the changes, I get a setfault upon running glxinfo:

```
# LIBGL_DEBUG=verbose glxinfo
name of display: :0.0
libGL: AtiGetClientDriverName: 15.20.3 fglrx (screen 0)
ukiDynamicMajor: found major device number 247
ukiDynamicMajor: found major device number 247
ukiDynamicMajor: found major device number 247
ukiOpenDevice: node name is /dev/ati/card0
ukiOpenDevice: open result is 4, (OK)
ukiGetBusid returned 'PCI:2:0:0'
ukiOpenDevice: node name is /dev/ati/card1
ukiOpenDevice: open result is 4, (OK)
ukiGetBusid returned 'PCI:3:0:0'
ukiOpenDevice: node name is /dev/ati/card2
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card3
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card4
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card5
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card6
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card7
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card8
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card9
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card10
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card11
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card12
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card13
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card14
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiOpenDevice: node name is /dev/ati/card15
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: open result is -1, (No such device)
ukiOpenDevice: Open failed
ukiDynamicMajor: found major device number 247
ukiOpenByBusid: Searching for BusID PCI:2:0:0
ukiOpenDevice: node name is /dev/ati/card0
ukiOpenDevice: open result is 4, (OK)
ukiOpenByBusid: ukiOpenMinor returns 4
ukiOpenByBusid: ukiGetBusid reports PCI:2:0:0
libGL: AtiGetClientDriverName: 15.20.3 fglrx (screen 1)
ukiDynamicMajor: found major device number 247
ukiDynamicMajor: found major device number 247
ukiOpenByBusid: Searching for BusID PCI:2:0:0
ukiOpenDevice: node name is /dev/ati/card0
ukiOpenDevice: open result is 5, (OK)
ukiOpenByBusid: ukiOpenMinor returns 5
ukiOpenByBusid: ukiGetBusid reports PCI:2:0:0
Segmentation fault
```

But I no longer need the `/usr/X11R6/lib64/modules/dri` -> `/run/opengl-driver/lib/dri symlink`, and `fglrx_dri.so` seems to have everything resolved:

```
$ ldd /run/opengl-driver/lib/dri/fglrx_dri.so
    linux-vdso.so.1 (0x00007ffc8c79f000)
    libstdc++.so.6 => /nix/store/81gmdmvsi9a3iyhk4hnxamm8hg8d82sx-gcc-4.9.3/lib64/libstdc++.so.6 (0x00007fbaa38de000)
    libpthread.so.0 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libpthread.so.0 (0x00007fbaa36c1000)
    librt.so.1 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/librt.so.1 (0x00007fbaa34b9000)
    libdl.so.2 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libdl.so.2 (0x00007fbaa32b5000)
    libm.so.6 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libm.so.6 (0x00007fbaa2fb2000)
    libgcc_s.so.1 => /nix/store/81gmdmvsi9a3iyhk4hnxamm8hg8d82sx-gcc-4.9.3/lib64/libgcc_s.so.1 (0x00007fbaa2d9c000)
    libXext.so.6 => /run/opengl-driver/lib/libXext.so.6 (0x00007fbaa2b8a000)
    libX11.so.6 => /run/opengl-driver/lib/libX11.so.6 (0x00007fbaa284d000)
    libc.so.6 => /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libc.so.6 (0x00007fbaa24ad000)
    /nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib64/ld-linux-x86-64.so.2 (0x00007fbaa644b000)
    libxcb.so.1 => /nix/store/dfwj9b6vb2g65asg681yw2w8knpmlqq4-libxcb-1.11/lib/libxcb.so.1 (0x00007fbaa228f000)
    libXau.so.6 => /nix/store/p408ns8dn0cfi4z4fzd6f10b9pvlfhss-libXau-1.0.8/lib/libXau.so.6 (0x00007fbaa208c000)
    libXdmcp.so.6 => /nix/store/xm4jqqq9m2nb9mczvv02z1lsyj225kvf-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fbaa1e87000)
```

Any feedback on the changes, or especially does anyone have an idea of why the segfault is happening?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11817
base-commit: 5a4e18397b16c95df9ebbae17c67b1fb55473f4e
