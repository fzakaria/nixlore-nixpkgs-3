From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-installed Wine 5.0 fails to initialize OpenGL
Date: Sat, 18 Apr 2020 19:00:49 +0000
Message-ID: <85509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85509
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have installed Wine normally via `nix-env`, from the unstable nixpkgs, in non-NixOS Linux. It works, but if I try to run anything that uses a graphical processor, I get this: `0009:err:wgl:X11DRV_WineGL_InitOpenglInfo  couldn't initialize OpenGL, expect problems`. Many programs do still run, but they're unacceptably slow unless they are very old.

**To Reproduce**
1. `nix-env -i wine` or `nix-env -iA nixpkgs.wineWowPackages.stable` (tested with both)
2. Copy or install some Windows program that uses the GPU to your wineprefix. Does not matter if the prefix is 32 or 64-bit. I use Heroes of Might and Magic IV as example here.
3. `cd ~/.wine/drive_c/Program Files (x86)/Ubisoft/Heroes IV`
4. `wine heroes4.exe`

**Expected behavior**
Program would run much faster, and no complains about OpenGL.

**Additional context**
OpenGL works otherwise. Also nix-installed Battle for Wesnoth (`nix-env -i wesnoth`) does not have problems. I'd guess Wesnoth uses OpenGL (I know it uses SDL). Even with Wine 5.0, OpenGL did work previously when Wine was installed with the system package manager.

I have tried installing and using NixGL. No change in behaviour. `glxinfo` outputs:

```
> glxinfo | grep OpenGL
OpenGL vendor string: Intel Open Source Technology Center
OpenGL renderer string: Mesa DRI Intel(R) HD Graphics 5500 (BDW GT2)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 20.0.4
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 3.0 Mesa 20.0.4
OpenGL shading language version string: 1.30
OpenGL context flags: (none)
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.1 Mesa 20.0.4
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.10
OpenGL ES profile extensions:

> nixGLIntel glxinfo | grep OpenGL
OpenGL vendor string: Intel Open Source Technology Center
OpenGL renderer string: Mesa DRI Intel(R) HD Graphics 5500 (Broadwell GT2) 
OpenGL core profile version string: 4.6 (Core Profile) Mesa 19.3.3
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile
OpenGL core profile extensions:
OpenGL version string: 3.0 Mesa 19.3.3
OpenGL shading language version string: 1.30
OpenGL context flags: (none)
OpenGL extensions:
OpenGL ES profile version string: OpenGL ES 3.1 Mesa 19.3.3
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.10
OpenGL ES profile extensions:
```

I don't know if this is related, but many Nix programs, including ones I mentioned, complain about `fontconfig` here's the full terminal output from Heroes IV:

```
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"unknown element "its:rules"

Fontconfig warning: "/etc/fonts/fonts.conf", line 6: Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"unknown element "its:translateRule"

Fontconfig error: "/etc/fonts/fonts.conf", line 6: Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'invalid attribute 'translate'

Fontconfig error: "/etc/fonts/fonts.conf", line 6: Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'invalid attribute 'selector'

Fontconfig error: "/etc/fonts/fonts.conf", line 7: Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'invalid attribute 'xmlns:its'

Fontconfig error: "/etc/fonts/fonts.conf", line 7: Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
invalid attribute 'version'Fontconfig warning: "/etc/fonts/fonts.conf", line 9: 
unknown element "description"
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
Cannot load config file from /etc/fonts/fonts.conf
0020:err:ntdll:RtlpWaitForCriticalSection section 0x7bec3b20 "/build/wine-5.0/dlls/ntdll/loader.c: loader_section" wait timed out in thread 0020, blocked by 0022, retrying (60 sec)
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
Fontconfig warning: "/etc/fonts/fonts.conf", line 5: unknown element "its:rules"
Fontconfig warning: "/etc/fonts/fonts.conf", line 6: unknown element "its:translateRule"
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'translate'
Fontconfig error: "/etc/fonts/fonts.conf", line 6: invalid attribute 'selector'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'xmlns:its'
Fontconfig error: "/etc/fonts/fonts.conf", line 7: invalid attribute 'version'
Fontconfig warning: "/etc/fonts/fonts.conf", line 9: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/fonts.conf
0009:fixme:ntdll:NtQuerySystemInformation info_class SYSTEM_PERFORMANCE_INFORMATION
0009:err:wgl:X11DRV_WineGL_InitOpenglInfo  couldn't initialize OpenGL, expect problems
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.0-1-default, openSUSE Tumbleweed, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixpkgs-20.09pre218717.05f0934825c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85509
