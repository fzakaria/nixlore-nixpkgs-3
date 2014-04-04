From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL on release-13.10
Date: Fri, 04 Apr 2014 15:29:17 +0000
Message-ID: <2124.c39577657@nixpkgs.nixlore.dev>
In-Reply-To: <2124@nixpkgs.nixlore.dev>
References: <2124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2124#issuecomment-39577657
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recompiled mesa with debugging symbols and flags, but that didn't get me much further.
```
./result/bin/glxinfo
name of display: :0.0
couldn't open libtxc_dxtn.so, software DXTn compression/decompression unavailable
rtasm_exec_malloc failed
rtasm/rtasm_x86sse.c:237:emit_modrm: Assertion `regmem.idx < 8' failed.

Program received signal SIGTRAP, Trace/breakpoint trap.
0xb7146b4c in ?? () from /run/opengl-driver/lib/libgallium.so.0
(gdb) bt
#0  0xb7146b4c in ?? () from /run/opengl-driver/lib/libgallium.so.0
#1  0xb711b28f in ?? () from /run/opengl-driver/lib/libgallium.so.0
#2  0xb711c45b in ?? () from /run/opengl-driver/lib/libgallium.so.0
#3  0xb714491d in ?? () from /run/opengl-driver/lib/libgallium.so.0
#4  0xb714567a in ?? () from /run/opengl-driver/lib/libgallium.so.0
#5  0xb7145e4c in ?? () from /run/opengl-driver/lib/libgallium.so.0
#6  0xb713c6cc in ?? () from /run/opengl-driver/lib/libgallium.so.0
#7  0xb7a4f573 in ?? () from /run/opengl-driver-32/lib/dri/nouveau_dri.so
#8  0xb7151119 in ?? () from /run/opengl-driver/lib/libgallium.so.0
#9  0xb7a41322 in ?? () from /run/opengl-driver-32/lib/dri/nouveau_dri.so
#10 0xb7253ca5 in ?? () from /run/opengl-driver/lib/libgallium.so.0
#11 0xb7a2beab in ?? () from /run/opengl-driver-32/lib/dri/nouveau_dri.so
#12 0xb7a28274 in ?? () from /run/opengl-driver-32/lib/dri/nouveau_dri.so
#13 0xb7fc3c5a in dri2_create_context_attribs (base=0x805e638, config_base=0x80a2c50, shareList=0x0, num_attribs=3, attribs=0xbfffe5c0, error=0xbfffe55c)
    at dri2_glx.c:315
#14 0xb7f884e9 in glXCreateContextAttribsARB (dpy=0x8050008, config=0x80a2c50, share_context=0x0, direct=1, attrib_list=0xbfffe5c0) at create_context.c:78
#15 0x08049ea8 in create_context_flags (dpy=0x8050008, fbconfig=0x80a2c50, major=3, minor=1, contextFlags=0, profileMask=1, direct=1) at glxinfo.c:731
#16 0x08049f8c in create_context_with_config (dpy=0x8050008, config=0x80a2c50, coreProfile=1, direct=1) at glxinfo.c:776
#17 0x0804a170 in print_screen_info (dpy=0x8050008, scrnum=0, allowDirect=1, coreProfile=1, limits=0, singleLine=0, coreWorked=0) at glxinfo.c:854
#18 0x0804c5d2 in main (argc=1, argv=0xbfffe884) at glxinfo.c:1731
```
I don't know how this got there... report it upstream?
Maybe it would be worth to run bisect on the release branch.
