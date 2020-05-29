From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Fri, 29 May 2020 10:05:28 +0000
Message-ID: <75868.c635889865@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-635889865
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantrinkle unfortunately that didn't work, I'm getting a different error now though:

```
$  blender   
/build/blender-2.79b/intern/ghost/intern/GHOST_WindowX11.cpp:303: X11 glXChooseVisual() failed, verify working openGL system!
initial window could not find the GLX extension
Writing: /tmp/blender.crash.txt
[1]    5048 segmentation fault (core dumped)  blender
```

```
$ cat /tmp/blender.crash.txt
   cat /tmp/blender.crash.txt 
# Blender 2.79 (sub 0), Unknown revision

# backtrace
blender(BLI_system_backtrace+0x30) [0x17642f0]
blender() [0xd75801]
/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6(+0x34c50) [0x7f1ddda4ec50]
blender(GHOST_GetDPIHint+0) [0x177ea70]
blender(WM_window_set_dpi+0x12) [0xd94a42]
blender(ED_screen_refresh+0xea) [0x107263a]
blender(ED_screens_initialize+0x2b) [0x1072cdb]
blender(WM_check+0x60) [0xd76190]
blender(wm_homefile_read+0x391) [0xd83171]
blender(WM_init+0xf0) [0xd856f0]
blender(main+0x21a) [0xd32d5a]
/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libc.so.6(__libc_start_main+0xee) [0x7f1ddda3bb8e]
blender(_start+0x2a) [0xd724aa]
```

I understand what's going on, the opengl detection code is failing for some reason. I'm just not really sure how to fix it, should I open up blender to just bypass it or something? I'll probably play with that later.

I can do things like glxgears. so it's not like it doesn't exist.
