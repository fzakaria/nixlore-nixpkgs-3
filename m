From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 19:01:51 +0000
Message-ID: <65017.c512945360@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512945360
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with building it myself, especially if I don't have to build the world. I'd be happy to document it on the wiki as well. However, I haven't found an override that works yet...

Trying with
```
  (pkgs.mesa.override {
    galliumDrivers = ["iris"];
    driDrivers = [];
    vulkanDrivers = [];
  });
```
```
Native C compiler: /nix/store/b8kdniwlxcppnsil2mq347aibf9hpm5d-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
Native C++ compiler: /nix/store/b8kdniwlxcppnsil2mq347aibf9hpm5d-gcc-wrapper-7.4.0/bin/c++ (gcc 7.4.0 "g++ (GCC) 7.4.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Program pkg-config found: YES (/nix/store/k4k297jyxk2hnhdykdz3mf3lxmmh52rb-pkg-config-0.29.2/bin/pkg-config)

meson.build:647:4: ERROR: Problem encountered: The nine state tracker requires gallium softpipe/llvmpipe.

A full log can be found at /build/mesa-19.1.1/build/meson-logs/meson-log.txt
builder for '/nix/store/bdzjm2s84zgpab0153pbbclr5hhc5inm-mesa-19.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/njpvcn8jg77rv9ca7p29hmi69q23r18x-opengl-drivers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vi050hsljmrj6ajy8ib31375360mxww2-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rccf1npijdky3l42zinw8vndbkddfxdd-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dmyliy2fcrj0raz1677p60qr0ajw53kn-nixos-system-xeep-19.09.git.git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dmyliy2fcrj0raz1677p60qr0ajw53kn-nixos-system-xeep-19.09.git.git.drv' failed
+ toplevel=

```

Trying with
```
  (pkgs.mesa.override {
    galliumDrivers = ["iris" "swrast "virgl" ];
    driDrivers = [];
    vulkanDrivers = [];
  });
```

```
Installing /build/mesa-19.1.1/build/meson-private/egl.pc to /nix/store/33vawb681frlh30m14zjva20kij72yw8-mesa-19.1.1/lib/pkgconfig
Installing /build/mesa-19.1.1/build/meson-private/osmesa.pc to /nix/store/33vawb681frlh30m14zjva20kij72yw8-mesa-19.1.1/lib/pkgconfig
Installing /build/mesa-19.1.1/build/meson-private/d3d.pc to /nix/store/33vawb681frlh30m14zjva20kij72yw8-mesa-19.1.1/lib/pkgconfig
Installing /build/mesa-19.1.1/build/meson-private/gl.pc to /nix/store/33vawb681frlh30m14zjva20kij72yw8-mesa-19.1.1/lib/pkgconfig
Running custom install script '/nix/store/7q2pgxz0yhf8b3dywq67x5m41gmhsagh-python3-3.7.3/bin/python3.7 /build/mesa-19.1.1/bin/install_megadrivers.py /build/mesa-19.1.1/build/src/gallium/targets/dri/libgallium_dri.so /nix/store/890sg02rppirhjk35ilk8zs7kqplpisz-mesa-19.1.1-drivers/lib/dri swrast_dri.so kms_swrast_dri.so iris_dri.so virtio_gpu_dri.so'
mv: missing file operand
Try 'mv --help' for more information.
builder for '/nix/store/f1vzhpzyg6s861iynl09mchsr8xh49kz-mesa-19.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/gwji4kq7rnz4z67j4k0pnzipd6j53hch-opengl-drivers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5x2xyb0pnyn6s92278qgn59s1p8xn3x3-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/25rf2r6nah2l7dmsc2gcy3ahaby6sq6l-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cplgh5rmypqhxr27dyhyfaxlfwflwf0i-nixos-system-xeep-19.09.git.git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cplgh5rmypqhxr27dyhyfaxlfwflwf0i-nixos-system-xeep-19.09.git.git.drv' failed
```


Trying with
```
  (pkgs.mesa.override {
    galliumDrivers = ["iris" "swrast "virgl" ];
  });
```

```
shrinking /nix/store/araywhc9s59jrnd7q5mrgl5kjm6vj0jr-mesa-19.1.1-drivers/lib/libEGL_mesa.so.0.0.0
shrinking /nix/store/araywhc9s59jrnd7q5mrgl5kjm6vj0jr-mesa-19.1.1-drivers/lib/d3d/d3dadapter9.so.1.0.0
strip is /nix/store/glhymgljg23hkyii6dgc5b276ajafm2x-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/araywhc9s59jrnd7q5mrgl5kjm6vj0jr-mesa-19.1.1-drivers/lib
patching script interpreter paths in /nix/store/araywhc9s59jrnd7q5mrgl5kjm6vj0jr-mesa-19.1.1-drivers
checking for references to /build/ in /nix/store/araywhc9s59jrnd7q5mrgl5kjm6vj0jr-mesa-19.1.1-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa
shrinking /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/glhymgljg23hkyii6dgc5b276ajafm2x-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa/lib
patching script interpreter paths in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa
checking for references to /build/ in /nix/store/2nvg25k83ykd5v3rzh1lrskhaspa63sm-mesa-19.1.1-osmesa...
substitute(): ERROR: file '/nix/store/rpglpf0b6lhn6yzd8j320m9y6nnqhxhs-mesa-19.1.1-dev/lib/pkgconfig/xatracker.pc' does not exist
builder for '/nix/store/g55qi27yba1kvj1h6lighr8q2jxfh29l-mesa-19.1.1.drv' failed with exit code 1
cannot build derivation '/nix/store/a7w7vi5yj51vgg5f11mmlmyhflv0as66-opengl-drivers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f4gxr49m9dv3vlhxil75kskws05ip0ha-etc-nixos.conf.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/520x3laaiyac2an1hcwn683srhirpa8b-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k0v200857268hhyly82l61abl1a5k6zh-nixos-system-xeep-19.09.git.git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k0v200857268hhyly82l61abl1a5k6zh-nixos-system-xeep-19.09.git.git.drv' failed
+ toplevel=

```
