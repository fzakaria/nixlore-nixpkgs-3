From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaapi doesn't work on intel (nixos 19.09)
Date: Mon, 14 Oct 2019 09:46:22 +0000
Message-ID: <71109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71109
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
vaapi doesn't work on Intel iGPU (Ivy Bridge). `vainfo` fails with:
```
libva info: VA-API version 1.1.0
libva info: va_getDriverName() returns 0
libva info: Trying to open /run/opengl-driver/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib/dri/i965_drv_video.so
libva info: Trying to open /usr/lib32/dri/i965_drv_video.so
libva error: /run/opengl-driver/lib/dri/i965_drv_video.so has no function __vaDriverInit_1_0
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```
There is indeed no symbol `__vaDriverInit_1_0` in this i965_drv_video.so, but there is `__vaDriverInit_1_5`.

I have those lines in my nixos config:
```nix
hardware.opengl.enable = true;
hardware.opengl.driSupport32Bit = true;
hardware.opengl.extraPackages = [
  pkgs.vaapiIntel
  pkgs.vaapiVdpau
  pkgs.libvdpau-va-gl
];
```

This CPU is pretty old, so I won't be able to try/switch to `intel-media-driver`.

https://github.com/NixOS/nixpkgs/issues/45508 might be realated.

**Metadata**
- system: "x86_64-linux"
- host os: Linux 5.3.5, NixOS, 19.09.741.dbad7c7d59f (Loris)
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.3
- channels(root): "nixos-19.09.741.dbad7c7d59f"
- channels(gurkan): "nixos1909-19.09.741.dbad7c7d59f"
- nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- vaapiIntel
# a list of nixos modules affected by the problem
module:
- hardware.opengl
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71109
