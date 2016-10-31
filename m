From: "KibaFox" <KibaFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bumblebee gives an error on ThinkPad - DRM interface version 1.4: Permission denied
Date: Mon, 31 Oct 2016 00:47:36 +0000
Message-ID: <20009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20009
X-GitHub-Login: KibaFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With bumblebee enabled, and trying to run `optirun glxgears` or `optirun -vv nvidia-settings`, I get the following error:

```
/dev/dri/card0: failed to set DRM interface version 1.4: Permission denied
```

Here's the exact output I get from _glxgears_:

```
$ optirun glxgears
[27399.443626] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied

[27399.443651] [ERROR]Aborting because fallback start is disabled.
```

And here's the exact output I get from _nvidia-settings_:

```
 $ optirun -vv nvidia-settings
[27263.604447] [DEBUG]Reading file: /nix/store/4kzhdhbcs0cy0g9gvgjsmlswp86ydylb-bumblebee-3.2.1/etc/bumblebee/bumblebee.conf
[27263.604617] [DEBUG]optirun version 3.2.1 starting...
[27263.604622] [DEBUG]Active configuration:
[27263.604624] [DEBUG] bumblebeed config file: /nix/store/4kzhdhbcs0cy0g9gvgjsmlswp86ydylb-bumblebee-3.2.1/etc/bumblebee/bumblebee.conf
[27263.604625] [DEBUG] X display: :8
[27263.604627] [DEBUG] LD_LIBRARY_PATH: /nix/store/l5rpp0k4l2npcxkd461s0i3dnfsvq8w5-nvidia-x11-367.35-4.4.24/lib:/nix/store/ywk3jz6j7yz404hcyc42nx4v8xl5cch3-nvidia-x11-367.35/lib
[27263.604629] [DEBUG] Socket path: /var/run/bumblebee.socket
[27263.604630] [DEBUG] Accel/display bridge: auto
[27263.604640] [DEBUG] VGL Compression: proxy
[27263.604642] [DEBUG] VGLrun extra options:
[27263.604644] [DEBUG] Primus LD Path: /usr/lib/primus:/usr/lib32/primus
[27263.604658] [DEBUG]Using auto-detected bridge virtualgl
[27263.835471] [INFO]Response: No - error: [XORG] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied

[27263.835487] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) /dev/dri/card0: failed to set DRM interface version 1.4: Permission denied

[27263.835492] [DEBUG]Socket closed.
[27263.835502] [ERROR]Aborting because fallback start is disabled.
[27263.835507] [DEBUG]Killing all remaining processes.
```
### Steps to reproduce

I'm producing this on my ThinkPad T530.  It has an NVIDIA NVS 5400M with Optimus support.  I added the following to my configuration:

```
hardware.bumblebee.enable = true;
hardware.bumblebee.connectDisplay = true;
```

After finding an article on the Arch Wiki on troubleshooting Bumblebee I followed [the suggestion on resolving this issue](https://wiki.archlinux.org/index.php/bumblebee#.2Fdev.2Fdri.2Fcard0:_failed_to_set_DRM_interface_version_1.4:_Permission_denied), and I tried adding the following to my configuration:

```
  services.xserver.config = ''
    Section "Screen"
      Identifier "Default Screen"
      Device "DiscreteNvidia"
    EndSection
  '';
```

However, this did not fix the issue.  It might be because this doesn't change `/etc/bumblebee/xorg.conf.nvidia` (or equivalent in NixOS).

You can find my exact configuration here: [nixos/hardware/thinkpad_t530.nix](https://github.com/KibaFox/nixos/blob/7dbfecc0d1d26db3989fca9319120948f3cd56b5/hardware/thinkpad_t530.nix#L43-L55)
## Technical details
- System: NixOS: 16.09.733.246c937 (Flounder)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 16.09.733.246c937
- Hardware: ThinkPad T530 Type 2429AW8 w/ NVIDIA NVS 5400M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20009
