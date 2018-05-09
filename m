From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch restarted X server
Date: Wed, 09 May 2018 12:11:47 +0000
Message-ID: <40218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40218
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

during my last update, which was probably between revision 1445 and 1449 a `nixos-rebuild switch` restarted my X-server which was quite a surprise.

```
  services.xserver = {
    enable = true;
    videoDrivers = [ "intel" ];
    deviceSection = ''
      Option      "AccelMethod"  "uxa"
    '';
    layout = "us";
    xkbOptions = "eurosign:e";
    config = ''
      Section "InputClass"
        Identifier "Logitech"
        MatchProduct "Logitech USB Laser Mouse"
        MatchIsPointer "true"
        MatchDevicePath "/dev/input/event*"
        # maps MMB to a different button
        Option "ButtonMapping" "1 8 3 4 5 6 7 2"
      EndSection
      Section "InputClass"
        Identifier "TPPS/2 IBM TrackPoint"
        MatchProduct "TPPS/2 IBM TrackPoint"
        MatchDevicePath "/dev/input/event*"
        Option "EmulateWheel" "true"
        Option "EmulateWheelButton" "2"
        Option "Evdev Wheel Emulation Timeout" "200"
      EndSection
    '';
    windowManager.i3.enable = true;
    displayManager = {
      sessionCommands = with pkgs; ''
        # synchronize clipboards
        ${autocutsel}/bin/autocutsel -s PRIMARY &
      '';
    };
  };
```

i'm not sure where to start but it could either be a systemd dependency which restarted xorg or it could be xorg itself.

* `nixos/modules/services/x11/xserver.nix` (looks good)
* `nixos/modules/services/x11/window-managers/i3.nix` (looks good)
* display-manager (?)

# display-manager

```
systemctl cat display-manager
# /nix/store/z6xpl883ms9vzyz849cic9d3zzcalkka-unit-display-manager.service/display-manager.service
[Unit]
After=systemd-udev-settle.service local-fs.target acpid.service systemd-logind.service
Description=X11 Server
Wants=systemd-udev-settle.service

[Service]
Environment="LD_LIBRARY_PATH=/run/opengl-driver/lib"
Environment="LOCALE_ARCHIVE=/nix/store/8kw71xqs5bz6s68dylv6y13082zn0023-glibc-locales-2.27/lib/locale/locale-archive"
Environment="PATH=/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin:/nix/store/n7km6qpl46bd9lkvf9cvzwv6gks7szls-findutil>
Environment="SLIM_CFGFILE=/nix/store/kphy4z1i4w9bs2gqvfh26m31jzf85zcl-slim.cfg"
Environment="SLIM_THEMESDIR=/nix/store/kmc39z5yxzyq2bh64ak3rfsv6lm3487a-slim-theme"
Environment="TZDIR=/nix/store/w4wn1sk992qshff66i8wf3xmmzqvaimv-tzdata-2017c/share/zoneinfo"

X-RestartIfChanged=false


ExecStart=/nix/store/476v5p12d00x5zlhsp9x5vc8rjrdi2vd-unit-script/bin/display-manager-start 
ExecStartPre=/nix/store/12n4894wz3s8dx59d281bzdzn2bxlppv-unit-script/bin/display-manager-pre-start
Restart=always
RestartSec=200ms
StartLimitBurst=3
StartLimitInterval=30s
SyslogIdentifier=display-manager
```

the `Restart=always`, is that new?


# revisions

```
root@lenovo-t530 ~# nix-env -p /nix/var/nix/profiles/system --list-generations
1445   2018-04-24 15:31:23   
1446   2018-05-04 11:05:00   
1447   2018-05-08 19:29:00   
1448   2018-05-08 19:34:39   
1449   2018-05-09 00:14:40   (current)
```

# nix-channel --list
```
nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```

# nixos-version
```
nixos-version
18.09.af55a0c-nixcloud_0aee8ab (Jellyfish)
```

oh and i can't re-trigger this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40218
