From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical profile wrongly set PulseAudio system-wide
Date: Fri, 28 Jun 2019 13:45:42 +0000
Message-ID: <63897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63897
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Given the following  in `configuration.nix`:
```

services.xserver = {
      enable = true;
      displayManager.slim.enable = true;
      desktopManager.plasma5 = {
        enable = true;
        enableQt4Support = false;
      };
      videoDrivers = ["intel" "nvidia" ];
      libinput.enable = true; 
    };

    # Enable sound in virtualbox appliances.
  hardware.pulseaudio.enable = true;
  hardware.pulseaudio.systemWide=true;
  sound.enable=true;
  environment.etc."pulse/system.pa".text="load-module pulse/system.pa";
```
Sound still doesn't work,`pacmd list` gives me no PulseAudio daemon or not in execution ad session daemon, while 
```
systemctl status pulseaudio
● pulseaudio.service - PulseAudio System-Wide Server
   Loaded: loaded (/nix/store/bwwv93ap5gxx1bxxpqsbhfz9fx5hva5b-unit-pulseaudio.service/pulseaudio.service; enabled; vendor preset: enabled)
   Active: active (running) since Fri 2019-06-28 15:22:00 CEST; 21min ago
 Main PID: 26632 (pulseaudio)
    Tasks: 6 (limit: 4915)
   Memory: 5.8M
   CGroup: /system.slice/pulseaudio.service
           ├─26632 /nix/store/31rrbkcb9cy0i8g249ydbjmd9j82pf4c-pulseaudio-12.2/bin/pulseaudio --daemonize=no --log-level=notice --system -n --file=/nix/store/59rhxwkg4d8ghkkwmgnifbsv57r0dxfd-default.pa
           └─26636 /nix/store/31rrbkcb9cy0i8g249ydbjmd9j82pf4c-pulseaudio-12.2/libexec/pulse/gsettings-helper

giu 28 15:43:48 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:49 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:50 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:51 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:52 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:53 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:54 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:55 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:56 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
giu 28 15:43:57 nixos pulseaudio[26632]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
```

### Steps to reproduce
- Enable sound as above
-Sound doesn't work


## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.09pre183832.20b993ef2c9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183832.20b993ef2c9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63897
