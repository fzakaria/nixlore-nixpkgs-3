From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blender segfaults on start
Date: Wed, 18 Dec 2019 12:58:36 +0000
Message-ID: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Blender doesn't start (exits with a segfault)

**To Reproduce**
Steps to reproduce the behavior:
1. Add blender to nixpkgs
2. switch
3. run `blender`

**Expected behavior**
It starts.

**Additional context**
This gets dumped on CLI:

```
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: radeonsi
libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
libGL error: failed to load driver: swrast
Received X11 Error:
        error code:   2
        request code: 152
        minor code:   34
        error text:   BadValue (integer parameter out of range for operation)
Writing: /tmp/blender.crash.txt
[1]    10259 segmentation fault (core dumped)  blender
```


   cat /tmp/blender.crash.txt 

```
# Blender 2.79 (sub 0), Unknown revision

# backtrace
blender(BLI_system_backtrace+0x30) [0x17642f0]
blender() [0xd75801]
/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6(+0x34c50) [0x7fc03445ac50]
blender(GHOST_GetDPIHint+0) [0x177ea70]
blender(WM_window_set_dpi+0x12) [0xd94a42]
blender(ED_screen_refresh+0xea) [0x107263a]
blender(ED_screens_initialize+0x2b) [0x1072cdb]
blender(WM_check+0x60) [0xd76190]
blender(wm_homefile_read+0x391) [0xd83171]
blender(WM_init+0xf0) [0xd856f0]
blender(main+0x21a) [0xd32d5a]
/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6(__libc_start_main+0xee) [0x7fc034447b8e]
blender(_start+0x2a) [0xd724aa]
```

Video driver
`OpenGL renderer string: Radeon RX 570 Series (POLARIS10, DRM 3.27.0, 4.19.81, LLVM 7.1.0)`

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 19.09.1625.0dc46b0e1c8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1625.0dc46b0e1c8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - blender
# a list of nixos modules affected by the problem
module:
```

I'm working around this at the moment by running it in a docker container (in case google finds this):
```shell
docker run -v /tmp/.X11-unix:/tmp/.X11-unix -v /home/jappie:/home/jappie -it ubuntu-blender
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75868
