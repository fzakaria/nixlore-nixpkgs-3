From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL.so missing in the mesa-drivers package
Date: Sun, 06 May 2018 10:46:26 +0000
Message-ID: <40001.c386870269@nixpkgs.nixlore.dev>
In-Reply-To: <40001@nixpkgs.nixlore.dev>
References: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001#issuecomment-386870269
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes:

```
$ echo $LD_LIBRARY_PATH | grep /run/opengl-driver/lib
/nix/store/b68fx6ng2nvrdffkgpk71c7a8412lapr-sane-config/lib/sane:/run/opengl-driver/lib
```
... but no `libGL.so` in this directory...

So, with a little more digging, when looking at the mesa-driver package contents (because /run/opengl-driver/lib is a symlink to `/nix/store/[...]-mesa-drivers[...]/lib` ), it looks like there is something wrong with what I have in this package on unstable:
```
ls -1 /nix/store/*mesa-drivers*/lib          
/nix/store/2z8y0ww6qrjrg7wlnq8lwlsqd8k18sk7-mesa-drivers+txc-17.3.6/lib:
bellagio
d3d
dri
libEGL.la
libEGL.so
libEGL.so.1
libEGL.so.1.0.0
libgbm.la
libgbm.so
libgbm.so.1
libgbm.so.1.0.0
libglapi.la
libglapi.so
libglapi.so.0
libglapi.so.0.0.0
libGLESv1_CM.la
libGLESv1_CM.so
libGLESv1_CM.so.1
libGLESv1_CM.so.1.1.0
libGLESv2.la
libGLESv2.so
libGLESv2.so.2
libGLESv2.so.2.0.0
libGL.la
libGL.so
libGL.so.1
libGL.so.1.2.0
libtxc_dxtn.la
libtxc_dxtn.so
libtxc_dxtn.so.0
libtxc_dxtn.so.0.0.0
libvulkan_intel.la
libvulkan_intel.so
libvulkan_radeon.la
libvulkan_radeon.so
libwayland-egl.la
libwayland-egl.so
libwayland-egl.so.1
libwayland-egl.so.1.0.0
libxatracker.la
libxatracker.so
libxatracker.so.2
libxatracker.so.2.3.0
libXvMCgallium.so
libXvMCgallium.so.1
libXvMCgallium.so.1.0.0
libXvMCnouveau.so
libXvMCnouveau.so.1
libXvMCnouveau.so.1.0
libXvMCnouveau.so.1.0.0
libXvMCr600.so
libXvMCr600.so.1
libXvMCr600.so.1.0
libXvMCr600.so.1.0.0
pkgconfig
vdpau

/nix/store/zlwfk9riq72lj6d2r57vacvf9adks71r-mesa-drivers+txc-17.3.8/lib:
bellagio
d3d
dri
libEGL_mesa.la
libEGL_mesa.so
libEGL_mesa.so.0
libEGL_mesa.so.0.0.0
libGLX_mesa.la
libGLX_mesa.so
libGLX_mesa.so.0
libGLX_mesa.so.0.0.0
libtxc_dxtn.la
libtxc_dxtn.so
libtxc_dxtn.so.0
libtxc_dxtn.so.0.0.0
libvulkan_intel.la
libvulkan_intel.so
libvulkan_radeon.la
libvulkan_radeon.so
libxatracker.la
libxatracker.so
libxatracker.so.2
libxatracker.so.2.3.0
libXvMCgallium.so
libXvMCgallium.so.1
libXvMCgallium.so.1.0.0
libXvMCnouveau.so
libXvMCnouveau.so.1
libXvMCnouveau.so.1.0
libXvMCnouveau.so.1.0.0
libXvMCr600.so
libXvMCr600.so.1
libXvMCr600.so.1.0
libXvMCr600.so.1.0.0
pkgconfig
vdpau
```
