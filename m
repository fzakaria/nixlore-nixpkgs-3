From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fullscreen opengl does not work, leads to hang
Date: Thu, 22 Mar 2018 23:22:31 +0000
Message-ID: <37673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37673
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Updated:

I am on nixos 18.03, but experienced it with 17.09 too.   
[Openarena](https://github.com/NixOS/nixpkgs/tree/master/pkgs/games/openarena) and [urbanterror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/urbanterror/default.nix) install, but upon starting them - the screen blacks out and appears to hang.  Switching to tty1 does not help, although I can blindly login, enter pass and initiate reboot.  The bug also corrupts plasma5 logs (Kscreen), so I have to remove the settings file to be able to log back. After reboot, they leave no logs.  

I tried "sleep 10 && openarena", while switching to tty - however they do not start until I switch back.  
I have R9 280 gpu with radeon driver.  glxgears works.  glxinfo shows direct rendering and opengl 4.5 support.  freeorion game works.  Plasma5 opengl compositor works fine.

Update:  
I have traced issue a bit further and apparently it happens the moment opengl application tries to grab fullscreen. I installed zandronum+doomseeker and was able to enter online game. Everything worked fine, until I entered Video options inside the game (the video modes were correctly listed) and switched Fullscreen to ON.  
Difference here is that upon reboot, the plasma5 Kscreen applied correct resolution and deletion of the Kscreen configuration was not necessary to login.  

Update 2:
I set following:
hardware.enableAllFirmware = true;
hardware.cpu.amd.updateMicrocode = true;
hardware.cpu.intel.updateMicrocode = true;
boot.kernelPackages = pkgs.linuxPackages_latest;

"uname --all" says I am using 4.15 kernel. Yet nothing changed.

I also noticed that monitor reports very strange resolution: "866 x 961 x 60 hz" (its 1920x1080 monitor, that has hdmi connection).


Extract from configuration.nix:
```
nixpkgs.config.allowUnfree = true; 
services.kmscon.hwRender = true;
services.xserver.videoDrivers = [ "radeon" ];
hardware.pulseaudio.enable = true;
hardware.pulseaudio.package = pkgs.pulseaudioFull;
hardware.pulseaudio.support32Bit = true;
hardware.opengl.driSupport32Bit = true;
hardware.opengl.s3tcSupport = true;
hardware.opengl.extraPackages = with pkgs; [ vaapiIntel vaapiVdpau libvdpau-va-gl ];
hardware.opengl.extraPackages32 = with pkgs; [ vaapiIntel vaapiVdpau libvdpau-va-gl ];
```

### Steps to reproduce
have openarena or urbanterror(unfree) in configuration nix.  
start any one.

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.27, NixOS, 18.03pre131327.0e7c9b32817 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre131327.0e7c9b32817, nixos17.09-17.09.3194.edf1079d43f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37673
