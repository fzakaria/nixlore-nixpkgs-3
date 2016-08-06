From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa's vdpau is broken
Date: Sat, 06 Aug 2016 13:25:12 +0000
Message-ID: <17559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17559
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
$ DISPLAY=:0 vdpauinfo
display: :0   screen: 0
Failed to open VDPAU backend libvdpau_r600.so: cannot open shared object file: No such file or directory
Error creating VDPAU device: 1
```
### Excepted result

vdpauinfo and other apps find the libvdpau_r600.so file and vdpau is working.
### Steps to reproduce
1. in config:

```
  environment.systemPackages = with pkgs; [
    libvdpau-va-gl vaapiVdpau glxinfo vdpauinfo
  ];
  hardware.opengl.enable = true;
  hardware.opengl.extraPackages = [ pkgs.libvdpau-va-gl pkgs.vaapiVdpau pkgs.vaapiIntel];
  services.xserver.videoDrivers = [ "ati" ];
```
1. nixos-rebuild switch (--upgrade)
2. optionaly restart display-manager
3. DISPLAY=:0 vdpauinfo
## Technical details
- System: latest nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17559
