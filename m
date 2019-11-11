From: "robashton" <robashton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Mon, 11 Nov 2019 17:39:36 +0000
Message-ID: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236
X-GitHub-Login: robashton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
X11 as a build-dependency causes run-time functionality to fail "out of the box" on largely vanilla nixos installation (running a Skylake chip).

**To Reproduce**
Steps to reproduce the behavior:
- Install intel-media-driver
- Git clone intel-media-sdk + set-up appropriate nix-shell
- Run the samples
- Samples don't work

The samples don't work because there is an actual bonafide implementation of PutSurface available, but it's failing (possibly a transient dependency, possibly an environmental issue, possibly even a bug in the driver itself - I haven't got time today to debug this - my nixos setup is new and clean though, so I'd expect this to work out of the box).

```
libva info: VA-API version 1.5.0
libva info: va_getDriverName() returns 0
libva info: User requested driver 'iHD'
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_5
libva error: No valid vtable entry for vaPutSurface
libva error: /run/opengl-driver/lib/dri/iHD_drv_video.so init failed
libva info: va_openDriver() returns -1

```

**Expected behavior**
- The driver work and the samples run well?

**Additional context**
(My job daily involves using quicksync/etc for development purposes, so I'll have to get to the bottom of this one way or another, but documenting the rough problem for others googling will have to do for now.

**Metadata**
[robashton@ashton-nuc:~]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.82, NixOS, 19.09.1149.107e2b7b29f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: intel-media-driver
```
https://github.com/intel/media-driver/blob/b00b71229287d280658e472883c9807a884d6afd/media_driver/linux/common/ddi/media_srcs.cmake#L43

Removing the X11 dependency means that the offending function isn't used and is replaced with a dummy - my override looks like this and I'm able to use quicksync effectively.

```
      (pkgs.intel-media-driver.overrideAttrs (oldAttrs: {
        name = "intel-media-driver";
        buildInputs = [ libva-full libdrm libva-utils xorg.libpciaccess intel-gmmlib  ];
        cmakeFlags = [
          "-DINSTALL_DRIVER_SYSCONF=OFF"
          "-DLIBVA_DRIVERS_PATH=${placeholder "out"}/lib/dri"
        ];
      }))
    ];

```

Note: I brought back in the tests (the tests failing are a sure-fire way of knowing you shouldn't be running this driver in the first place or it's broken), and libdrm is specified as a dependency on the repo so I dragged that in as well for completeness.

The next debug step will probably be to bring in X11 again, and strace or even debug the driver code to find why it doesn't work though. I'll report back if I learn more..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73236
