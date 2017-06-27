From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 19:54:48 +0000
Message-ID: <26596.c311466952@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311466952
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... So here's where the `/run/opengl-drivers` env is created (in `nixos/modules/hardware/opengl.nix`):

```
  makePackage = p: pkgs.buildEnv {
    name = "mesa-drivers+txc-${p.mesa_drivers.version}";
    paths =
      [ p.mesa_drivers
        p.mesa_drivers.out # mainly for libGL
        (if cfg.s3tcSupport then p.libtxc_dxtn else p.libtxc_dxtn_s2tc)
      ];
  };

  // As I'll note below, `cfg.package` defaults to the above expression,
  // but enabling the "nvidia" driver will result in `cfg.package` being overriden,
  // and that cfg.package doesn't include `p.mesa_drivers` etc.
  package = pkgs.buildEnv {
    name = "opengl-drivers";
    paths = [ cfg.package ] ++ cfg.extraPackages;
  };

```

And here's what I get when I don't enable the `"nvidia"` driver:

```
/nix/store/imwpn4dkyz7wypgm9nnl0b533q9yw8n1-opengl-drivers/lib/dri
├── gallium_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/gallium_dri.so
├── gallium_drv_video.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/gallium_drv_video.so
├── i915_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/i915_dri.so
├── i965_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/i965_dri.so
├── i965_drv_video.la -> /nix/store/nzwazgrr6lwsx6xaysj7xdrs42rv7rhj-libva-intel-driver-1.7.3/lib/dri/i965_drv_video.la
├── i965_drv_video.so -> /nix/store/nzwazgrr6lwsx6xaysj7xdrs42rv7rhj-libva-intel-driver-1.7.3/lib/dri/i965_drv_video.so
├── kms_swrast_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/kms_swrast_dri.so
├── mesa_dri_drivers.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/mesa_dri_drivers.so
├── nouveau_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/nouveau_dri.so
├── nouveau_drv_video.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/nouveau_drv_video.so
├── nouveau_vieux_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/nouveau_vieux_dri.so
├── nvidia_drv_video.so -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/nvidia_drv_video.so
├── r200_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/r200_dri.so
├── r300_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/r300_dri.so
├── r600_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/r600_dri.so
├── r600_drv_video.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/r600_drv_video.so
├── radeon_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/radeon_dri.so
├── radeonsi_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/radeonsi_dri.so
├── radeonsi_drv_video.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/radeonsi_drv_video.so
├── s3g_drv_video.so -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/s3g_drv_video.so
├── swrast_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/swrast_dri.so
├── vdpau_drv_video.la -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/vdpau_drv_video.la
├── vdpau_drv_video.so -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/vdpau_drv_video.so
└── vmwgfx_dri.so -> /nix/store/9rwhmb7l66sf0dxgc2rnj5f85j5payg0-mesa-drivers+txc-17.1.1/lib/dri/vmwgfx_dri.so
```

But, interestingly, when the `"nvidia"` drver is enabled, the `opengl-driver` env is overridden with (in `nixos/modules/hardware/video/nvidia.nix`):

```
  nvidiaPackage = nvidia: pkgs:
    if !nvidia.useGLVND then nvidia.out
    else pkgs.buildEnv {
      name = "nvidia-libs";
      paths = [ pkgs.libglvnd nvidia.out ];
    };
```

So `mesa_drivers` is no longer in the env, and now I'm left with this:

```
/nix/store/a2mb7pg6qjk1xh9alp3wlskv54h6ff38-opengl-drivers/lib/dri
├── i965_drv_video.la -> /nix/store/nzwazgrr6lwsx6xaysj7xdrs42rv7rhj-libva-intel-driver-1.7.3/lib/dri/i965_drv_video.la
├── i965_drv_video.so -> /nix/store/nzwazgrr6lwsx6xaysj7xdrs42rv7rhj-libva-intel-driver-1.7.3/lib/dri/i965_drv_video.so
├── nvidia_drv_video.so -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/nvidia_drv_video.so
├── s3g_drv_video.so -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/s3g_drv_video.so
├── vdpau_drv_video.la -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/vdpau_drv_video.la
└── vdpau_drv_video.so -> /nix/store/cjahl0i6zr50rd2lap5yvif9gdfjw5d0-libva-vdpau-driver-0.7.4/lib/dri/vdpau_drv_video.so
```

Also interesting (from `journalctl -u display-manager`):

Jan 18 02:28:02 cstrahan-mbp-nixos display-manager[2871]: (II) Loading sub module "dri2"
Jan 18 02:28:02 cstrahan-mbp-nixos display-manager[2871]: (II) LoadModule: "dri2"
Jan 18 02:28:02 cstrahan-mbp-nixos display-manager[2871]: (II) Module "dri2" already built-in
Jan 18 02:28:02 cstrahan-mbp-nixos display-manager[2871]: (II) NVIDIA(0): [DRI2] Setup complete
Jan 18 02:28:02 cstrahan-mbp-nixos display-manager[2871]: (II) NVIDIA(0): [DRI2]   VDPAU driver: nvidia

So I'm surprised by the `libGL: screen 0 does not appear to be DRI2 capable` message from `zoom-us`...

I might try the `"nouveau"` driver and see if things look any different. If so, perhaps we need to tweak the way the proprietary nvidia drivers are handled.
