From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Wayland session uses llvmpipe for OpenGL, not hardware acceleration
Date: Sat, 21 Oct 2017 13:02:06 +0000
Message-ID: <30649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30649
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running a wayland session with `export $(dbus-launch); startplasmacompositor` on a tty, everything seems to work, but OpenGL applications are quite slow. Running `glxinfo` reveals that they are using `llvmpipe`. (This might just be an XWayland thing, but I'm not sure.) Firefox (on XWayland) also says it is using llvmpipe.

I have an AMD GPU and have the following opengl-related options enabled:

```
services.xserver.enable = true;
services.xserver.videoDrivers = [ "amdgpu" ];                                                        
hardware.opengl.driSupport32Bit = true;
```

### Steps to reproduce

1. Start KDE with `export $(dbus-launch); startplasmacompositor`.
2. Run `glxinfo` in a terminal to see that it is using llvmpipe.

## Technical details

* System: 18.03pre118265.df528e4472 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre118265.df528e4472
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30649
