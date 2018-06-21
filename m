From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Thu, 21 Jun 2018 16:02:25 +0000
Message-ID: <41392.c399156095@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-399156095
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem even with `services.xserver.videoDrivers=["nvidia" "intel"]`

However if I do
```
ls /run/opengl-driver/lib    
libcuda.so               libGLESv1_CM_nvidia.so         libGL.so.1               libnvidia-compiler.so                libnvidia-fbc.so            libnvidia-opencl.so
libcuda.so.1             libGLESv1_CM_nvidia.so.1       libGL.so.1.0.0           libnvidia-compiler.so.1              libnvidia-fbc.so.1          libnvidia-opencl.so.1
libcuda.so.390.48        libGLESv1_CM_nvidia.so.390.48  libGLX.la                libnvidia-compiler.so.390.48         libnvidia-fbc.so.390.48     libnvidia-opencl.so.390.48
libEGL.la                libGLESv1_CM.so                libGLX_nvidia.so         libnvidia-eglcore.so                 libnvidia-glcore.so         libnvidia-ptxjitcompiler.so
libEGL_nvidia.so         libGLESv1_CM.so.1              libGLX_nvidia.so.0       libnvidia-eglcore.so.1               libnvidia-glcore.so.1       libnvidia-ptxjitcompiler.so.1
libEGL_nvidia.so.0       libGLESv1_CM.so.1.0.0          libGLX_nvidia.so.390.48  libnvidia-eglcore.so.390.48          libnvidia-glcore.so.390.48  libnvidia-ptxjitcompiler.so.390.48
libEGL_nvidia.so.390.48  libGLESv2.la                   libGLX.so                libnvidia-egl-wayland.so             libnvidia-glsi.so           libnvidia-tls.so
libEGL.so                libGLESv2_nvidia.so            libGLX.so.0              libnvidia-egl-wayland.so.1           libnvidia-glsi.so.1         libnvidia-tls.so.1
libEGL.so.1              libGLESv2_nvidia.so.1          libGLX.so.0.0.0          libnvidia-egl-wayland.so.1.0.2       libnvidia-glsi.so.390.48    libnvidia-tls.so.390.48
libEGL.so.1.0.0          libGLESv2_nvidia.so.390.48     libnvcuvid.so            libnvidia-encode.so                  libnvidia-ifr.so            libOpenGL.la
libGLdispatch.la         libGLESv2.so                   libnvcuvid.so.1          libnvidia-encode.so.1                libnvidia-ifr.so.1          libOpenGL.so
libGLdispatch.so         libGLESv2.so.2                 libnvcuvid.so.390.48     libnvidia-encode.so.390.48           libnvidia-ifr.so.390.48     libOpenGL.so.0
libGLdispatch.so.0       libGLESv2.so.2.0.0             libnvidia-cfg.so         libnvidia-fatbinaryloader.so         libnvidia-ml.so             libOpenGL.so.0.0.0
libGLdispatch.so.0.0.0   libGL.la                       libnvidia-cfg.so.1       libnvidia-fatbinaryloader.so.1       libnvidia-ml.so.1           tls
libGLESv1_CM.la          libGL.so                       libnvidia-cfg.so.390.48  libnvidia-fatbinaryloader.so.390.48  libnvidia-ml.so.390.48      vdpau
```

Should this stuff be in `/run/opengl-driver/lib/dri`?
