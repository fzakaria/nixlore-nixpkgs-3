From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVIDIA/Xorg segfaults with hardened profile
Date: Tue, 14 May 2019 11:48:29 +0000
Message-ID: <61489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61489
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the hardened profile imported, Xorg on NVIDIA always segfaults on startup with:
```
[    43.702] (EE) Backtrace:
[    43.703] (EE) 0: /nix/store/aq6widncxzcr8kndsrr42a9c61r39qll-xorg-server-1.20.4/bin/X (OsSigHandler+0x29) [0x59af79]
[    43.703] (EE) 1: /nix/store/xqs95fqkjb1kd102yjv5h5q57gcsafb3-glibc-2.27/lib/libpthread.so.0 (funlockfile+0x50) [0x7bdefc8598af]
[    43.704] (EE) 2: /nix/store/xqs95fqkjb1kd102yjv5h5q57gcsafb3-glibc-2.27/lib/libc.so.6 (__memmove_avx_unaligned_erms+0x211) [0x7bdefc7e3bf1]
[    43.705] (EE) 3: /nix/store/db8dmfz95lk5pfamvfl9sjg71wnilj7f-malloc-provider-graphene-hardened/lib/libhardened_malloc.so (realloc+0x35d) [0x7bdefced970d]
[    43.705] (EE) 4: /nix/store/aq6widncxzcr8kndsrr42a9c61r39qll-xorg-server-1.20.4/bin/X (XNFreallocarray+0x9) [0x59dc29]
[    43.705] (EE) 5: /nix/store/aq6widncxzcr8kndsrr42a9c61r39qll-xorg-server-1.20.4/bin/X (xf86AllocateEntityPrivateIndex+0x58) [0x475a38]
[    43.705] (EE) 6: /nix/store/xdj3r6d4ci73d65adh57hk6b03qg81lr-libglvnd-1.0.0/lib/libGLdispatch.so.0 (nvidiaAddDrawableHandler+0x4f72da) [0x721f8650e084]
[    43.705] (EE) 
[    43.705] (EE) Segmentation fault at address 0x723e5a4544c0
```
### Steps to reproduce

Use nixpkgs master on a machine with an NVIDIA card.

In the system configuration:
1. Use
```
services.xserver = { videoDrivers = [ "nvidia" ]; };
hardware.opengl = { enable = true; driSupport = true; };
services.xserver = { enable = true; displayManager.startx.enable = true; };
```
2. Import `<nixpkgs/nixos/modules/profiles/hardened.nix>`
3. Keep the default `environment.memoryAllocator.provider = "graphene-hardened"`

`startx` and observe a segfault.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.42-hardened, NixOS, 19.09.git.11851bd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Maybe `environment.memoryAllocator.provider = "libc";` should remain the default in hardened, or maybe `graphene-hardened` should be marked incompatible with nvidia?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61489
