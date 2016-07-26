From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vaapiIntel driver broken with unstable
Date: Tue, 26 Jul 2016 01:11:13 +0000
Message-ID: <17264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17264
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The VA-API driver is not auto-detected when using `vaapiIntel` on modern hardware (Skylake i5-6200U, supported by the driver according to [1](https://cgit.freedesktop.org/vaapi/intel-driver/tree/README)). Verifying with `vainfo`, which requires `libva` to be installed, fails (see below). Additionally, `mpv` compiled with `vaapiSupport` fails to detect the vaapi hardware codec.
### Steps to reproduce
- Set `hardware.opengl.extraPackages = with pkgs; [ vaapiIntel ];` in `configuration.nix` on vaapi compatible hardware.
- Install libva, globally, or locally (`nix-env -i libva`)
- Run vainfo:

```
$ vainfo
libva info: VA-API version 0.39.0
libva info: va_getDriverName() returns 0
libva info: Trying to open /nix/store/18smdis2awmwmggljj45ngwanzm6p3sd-libva-1.7.0/lib/dri/i965_drv_video.so
libva info: va_openDriver() returns -1
vaInitialize failed with error code -1 (unknown libva error),exit
```
## Technical details
- System: 16.09pre87381.ddb7588 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre87381.ddb7588

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17264
