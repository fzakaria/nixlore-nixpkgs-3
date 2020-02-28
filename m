From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fix AArch64 build
Date: Fri, 28 Feb 2020 10:06:48 +0000
Message-ID: <81211.c592442627@nixpkgs.nixlore.dev>
In-Reply-To: <81211@nixpkgs.nixlore.dev>
References: <81211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81211#issuecomment-592442627
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change would break the `firefox-esr` package. Perhaps we must retain the old patch in case firefox is sufficiently old (68.X.Yesr) and use the newer patch for all the other builds?


```
npacking source archive /nix/store/222za5548bfrhrpfm13g1dpng75xhsiy-firefox-68.5.0esr.source.tar.xz
source root is firefox-68.5.0
setting SOURCE_DATE_EPOCH to timestamp 1581035317 of file firefox-68.5.0/sourcestamp.txt
patching sources
applying patch /nix/store/z0ib43s19d95ljf77cz7dmg86zi86f95-env_var_for_system_dir.patch
patching file toolkit/xre/nsXREDirProvider.cpp
Hunk #1 succeeded at 305 (offset 3 lines).
applying patch /nix/store/5r8vjl15hvxnwn1hq7px0grakz308lv7-build-arm-libopus.patch
patching file media/libopus/silk/arm/arm_silk_map.c
applying patch /nix/store/vcnf3qq5v97l3grjcj4cw4nalmi7w0x8-b3d8b08265b800165d684281d19ac845a8ff9a66
patching file gfx/2d/SwizzleNEON.cpp
Hunk #1 FAILED at 407.
1 out of 1 hunk FAILED -- saving rejects to file gfx/2d/SwizzleNEON.cpp.rej
builder for '/nix/store/2f3876vcid3vbla44xjh7mszqs45mfzj-firefox-esr-unwrapped-68.5.0esr.drv' failed with exit code 1
```
