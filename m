From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xserver: replace XKB_BINDIR with compile time option
Date: Mon, 03 Oct 2016 15:02:36 +0000
Message-ID: <19196.c251130888@nixpkgs.nixlore.dev>
In-Reply-To: <19196@nixpkgs.nixlore.dev>
References: <19196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19196#issuecomment-251130888
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rebooting my laptop into gdm 3.22 (previous testing was in a vm), I can confirm that DRI still works:

```
=======================================================
    glmark2 2014.03
=======================================================
    OpenGL Information
    GL_VENDOR:     Intel Open Source Technology Center
    GL_RENDERER:   Mesa DRI Intel(R) Haswell Mobile 
    GL_VERSION:    3.0 Mesa 12.0.2
=======================================================
```

I grepped `xorg.xorgserver.src` for `DRI_DRIVER_PATH` and could not find an occurence with `XORG_` prefix. This leads me to believe that setting `XORG_DRI_DRIVER_PATH` has no impact (or is it used in another xorg package?)

It works without this env var because xorgserver's configure script discovers `DRI_DRIVER_PATH` via pkg-config:

```
[nix-shell:/tmp/xorg-server-1.18.3]$ pkg-config  --variable=dridriverdir dri
/run/opengl-driver/lib/dri
```

If someone confirms my assumptions, I'll file a PR removing `XORG_DRI_DRIVER_PATH` 

@edolstra ? :relaxed:
