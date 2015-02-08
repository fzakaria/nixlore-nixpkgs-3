From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libdbus calls the wrong dbus-launch binary (was gnome-keyring-daemon[1898]: couldn't connect to dbus session bus)
Date: Sun, 08 Feb 2015 17:41:37 +0000
Message-ID: <4414.c73421676@nixpkgs.nixlore.dev>
In-Reply-To: <4414@nixpkgs.nixlore.dev>
References: <4414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4414#issuecomment-73421676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman doesn't look like... I've just tried a clean install in qemu and here what I've got again

``` bash
[root@nixos-qemu:~]# journalctl -b |grep -i gnome-keyr
Feb 08 18:30:25 nixos-qemu gnome-keyring-daemon[1542]: GLib-GIO: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Feb 08 18:30:25 nixos-qemu gnome-keyring-daemon[1542]: couldn't connect to dbus session bus: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Feb 08 18:30:25 nixos-qemu gnome-keyring-daemon[1542]: couldn't connect to dbus session bus: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
Feb 08 18:30:26 nixos-qemu gnome-keyring-daemon[1542]: The GPG agent was already initialized
Feb 08 18:30:26 nixos-qemu gnome-keyring-daemon[1542]: couldn't connect to dbus session bus: /nix/store/lnpz29inqp7fn4pra8r4d75xp9sllxax-dbus-libs-1.8.12/bin/dbus-launch terminated abnormally without any error message
Feb 08 18:30:26 nixos-qemu gnome-keyring-daemon[1542]: The SSH agent was already initialized
Feb 08 18:30:26 nixos-qemu gnome-keyring-daemon[1542]: The PKCS#11 component was already initialized

[root@nixos-qemu:~]# date
Sun Feb  8 18:31:10 CET 2015

[root@nixos-qemu:~]# nixos-version 
14.12.374.61adf9e (Caterpillar)
```

`/etc/nixos/configuration.nix`

```
{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.loader.grub.enable = true;
  boot.loader.grub.version = 2;
  boot.loader.grub.device = "/dev/sda";

  networking.hostName = "nixos-qemu";
  networking.hostId = "0b1bb429";

  services.openssh.enable = true;

  services.xserver.enable = true;
  services.xserver.layout = "us";

  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
}
```

### Checking the error message further

``` bash
[root@nixos-qemu:~]# ls -la /nix/store/lnpz29inqp7fn4pra8r4d75xp9sllxax-dbus-libs-1.8.12/bin/dbus-launch
ls: cannot access /nix/store/lnpz29inqp7fn4pra8r4d75xp9sllxax-dbus-libs-1.8.12/bin/dbus-launch: No such file or directory

[root@nixos-qemu:~]# ls -la /nix/store/*/bin/dbus-launch
lrwxrwxrwx 1 root nixbld    77 Jan  1  1970 /nix/store/12bbnls9xci5bvhikp4dwcs8x89pd282-system-path/bin/dbus-launch -> /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/bin/dbus-launch
lrwxrwxrwx 1 root nixbld    77 Jan  1  1970 /nix/store/pfggm4anqpns2cd7qhy20awx1b0dz86h-system-path/bin/dbus-launch -> /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/bin/dbus-launch
-r-xr-xr-x 1 root root   30680 Jan  1  1970 /nix/store/qa5hh3mfca7cmqzwy9psg2k7pibkg5sx-dbus-tools-1.8.12/bin/dbus-launch
```

`gnome-keyring-daemon` is looking for the `dbus-launch` in the `dbus-libs` instead of `dbus-tools`.

either pkg-config argument has to be changed at some point of `gnome-keyring-daemon` build or maybe to play with `BuildInputs` to include `dbus.libs` there for the `nixpkgs/pkgs/desktops/gnome-3/3.12/core/gnome-keyring/default.nix`  (the same way as it is in `nixpkgs/pkgs/desktops/gnome-2/desktop/gnome-keyring/default.nix`)

Pitty it takes so much time to compile every dependency of `gnome-keyring-daemon`... is there a way to leverage ccache with nix ? ( I checked in IRC logs, seems jack_c managed to use it, see http://nixos.org/irc/logs/log.20121203 )
