From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Sun, 09 Sep 2018 16:11:24 +0000
Message-ID: <37369.c419726404@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-419726404
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

static executables can load dynamic libraries just fine. Here's a test case covering this behavior: https://github.com/ziglang/zig/tree/7c9f7b72c59e7c6de38038f512ae332fc164e8d7/test/standalone/load_dynamic_library

on my system,
`LD_LIBRARY_PATH=/run/opengl-driver/lib:/run/opengl-driver-32/lib`

in this dir:

```
bellagio              libtxc_dxtn.so         libXvMCgallium.so.1
d3d                   libtxc_dxtn.so.0       libXvMCgallium.so.1.0.0
dri                   libtxc_dxtn.so.0.0.0   libXvMCnouveau.so
libEGL_mesa.la        libvulkan_intel.la     libXvMCnouveau.so.1
libEGL_mesa.so        libvulkan_intel.so     libXvMCnouveau.so.1.0
libEGL_mesa.so.0      libvulkan_radeon.la    libXvMCnouveau.so.1.0.0
libEGL_mesa.so.0.0.0  libvulkan_radeon.so    libXvMCr600.so
libGLX_mesa.la        libxatracker.la        libXvMCr600.so.1
libGLX_mesa.so        libxatracker.so        libXvMCr600.so.1.0
libGLX_mesa.so.0      libxatracker.so.2      libXvMCr600.so.1.0.0
libGLX_mesa.so.0.0.0  libxatracker.so.2.3.0  pkgconfig
libtxc_dxtn.la        libXvMCgallium.so      vdpau
```

how is code supposed to know which one to load?
