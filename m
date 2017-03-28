From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm crash on unstable
Date: Tue, 28 Mar 2017 14:28:59 +0000
Message-ID: <24172.c289788199@nixpkgs.nixlore.dev>
In-Reply-To: <24172@nixpkgs.nixlore.dev>
References: <24172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24172#issuecomment-289788199
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get it to work in a VM, too, but segfaults on my Thinkpad T460s.

Extended log excerpt here: https://gist.github.com/globin/2f8950b3161c5c03ef83b8c787287a66

Probably relevant parts:
```
Mar 28 15:34:30 hostname gdm-launch-environment][1029]: GdmSessionWorker: child (pid:1180) done (signal:1)
Mar 28 15:34:30 hostname gdm-launch-environment][1029]: GdmSessionWorker: uninitializing PAM
Mar 28 15:34:30 hostname gdm-launch-environment][1029]: GdmSessionWorker: state NONE
Mar 28 15:34:30 hostname org.gnome.Shell.desktop[1275]: could not connect to wayland server
Mar 28 15:34:30 hostname org.gnome.Shell.desktop[1275]: (EE)
Mar 28 15:34:30 hostname org.gnome.Shell.desktop[1275]: Fatal server error:
Mar 28 15:34:30 hostname org.gnome.Shell.desktop[1275]: (EE) Couldn't add screen
Mar 28 15:34:30 hostname org.gnome.Shell.desktop[1275]: (EE)
Mar 28 15:34:30 hostname gdm[813]: Child process 1029 was already dead.
Mar 28 15:34:30 hostname gdm[813]: Unable to kill session worker process
```

```
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: state SESSION_OPENED
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'DCONF_PROFILE=gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GDM_SEAT_ID=seat0'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'RUNNING_UNDER_GDM=true'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GVFS_DISABLE_FUSE=1'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GVFS_REMOTE_VOLUME_MONITOR_IGNORE=1'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GIO_USE_VFS=local'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GDM_VERSION=3.22.0'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'GNOME_SHELL_SESSION_MODE=gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'XCURSOR_PATH=~/.icons:/nix/store/fnlfc5v6zzfxkgb2rycql9f5lij3qk90-system-path/share/icons'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'USER=gdm'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/ab6d68y1dnj3qxy2srhxn3l0lanbdzhp-gnome-session-3.22.0/bin:/nix/store/4d6f8hg5gv20nsbq7b52qzn6bcs4fvlh-coreutils-8.26/bin:/nix/store/f3vl26f3n18khgq1kybnzvwjbm0r9grg-findutils-4.6.0/bin:/nix/store/28kkn4w4k4ay6aihbi1x1hpmicz3wq88-gnugrep-3.0/bin:/nix/store/0xwrn1p8fp8h3cynszpgbmhmydbzhns5-gnused-4.4/bin:/nix/store/mnm47q4c1dxxym2rr8gr0cb3axg5jn6q-systemd-232/bin:/nix/store/ab6d68y1dnj3qxy2srhxn3l0lanbdzhp-gnome-session-3.22.0/sbin:/nix/store/4d6f8hg5gv20nsbq7b52qzn6bcs4fvlh-coreutils-8.26/sbin:/nix/store/f3vl26f3n18khgq1kybnzvwjbm0r9grg-findutils-4.6.0/sbin:/nix/store/28kkn4w4k4ay6aihbi1x1hpmicz3wq88-gnugrep-3.0/sbin:/nix/store/0xwrn1p8fp8h3cynszpgbmhmydbzhns5-gnused-4.4/sbin:/nix/store/mnm47q4c1dxxym2rr8gr0cb3axg5jn6q-systemd-232/sbin'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: Set PAM environment variable: 'XDG_DATA_DIRS=/nix/store/4vvbsyka6b983c22sr6vyirxbs8qbykk-gdm-3.22.0/share/gdm/greeter:/usr/local/share/:/usr/share/'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: start program: /nix/store/4vvbsyka6b983c22sr6vyirxbs8qbykk-gdm-3.22.0/libexec/gdm-wayland-session "gnome-session --autostart /nix/store/4vvbsyka6b983c22sr6vyirxbs8qbykk-gdm-3.22.0/share/gdm/greeter/autostart --debug"
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: attempting to change state to SESSION_STARTED
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: opening session for program '/nix/store/4vvbsyka6b983c22sr6vyirxbs8qbykk-gdm-3.22.0/libexec/gdm-wayland-session'
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: jumping to VT 1
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: first setting graphics mode to prevent flicker
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: VT mode did need to be fixed
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: session opened creating reply...
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: state SESSION_STARTED
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSession worker: watching pid 1583
Mar 28 15:34:31 hostname gdm-launch-environment][1583]: GdmSessionWorker: could not take control of tty: Operation not permitted
Mar 28 15:34:31 hostname gdm-wayland-session[1583]: Enabling debugging
Mar 28 15:34:31 hostname gdm-wayland-session[1583]: Running session message bus
Mar 28 15:34:31 hostname gdm-wayland-session[1583]: session message bus already running, not starting another one
Mar 28 15:34:31 hostname gdm-wayland-session[1583]: Running wayland session
Mar 28 15:34:31 hostname gsettings[1587]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Mar 28 15:34:31 hostname kernel: show_signal_msg: 39 callbacks suppressed
Mar 28 15:34:31 hostname kernel: gnome-session-f[1591]: segfault at 0 ip 00007f752c899da9 sp 00007fff478274d0 error 4 in libgtk-3.so.0.2200.8[7f752c5b6000+6fc000]
Mar 28 15:34:31 hostname gdm-wayland-session[1583]: session was killed with status 15
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: child (pid:1583) done (status:0)
Mar 28 15:34:31 hostname gdm-launch-environment][1565]: GdmSessionWorker: uninitializing PAM
Mar 28 15:34:31 hostname systemd-logind[683]: Removed session c2.
```

My relevant nixos config, mostly stolen from the one above:
```
{ config, pkgs, lib, ... }:

with lib;

{
  hardware = {
    pulseaudio.enable = true;
    pulseaudio.package = pkgs.pulseaudioFull;
    bluetooth.enable = true;
    opengl.extraPackages = [ pkgs.vaapiIntel ];
  };

  services = {
    acpid.enable = true;
    nscd.enable = false;

    avahi = {
      enable = true;
      ipv6 = true;
    };

    timesyncd.enable = false;
    chrony.enable = true;

    dbus = {
      enable = true;
      packages = [ pkgs.gnome3.gconf ];
    };

    gnome3.gnome-user-share.enable = false;
    gnome3.seahorse.enable = false;
    gnome3.sushi.enable = false;
    gnome3.tracker.enable = false;
    telepathy.enable = false;
    packagekit.enable = pkgs.lib.mkForce false;

    xserver = {
      enable = true;
      exportConfiguration = true;
      videoDrivers = [ "intel" ];
      tty = null;
      display = null;
      deviceSection = ''
        Option "AccelMethod" "uxa"
      '';
      displayManager.slim.enable = false;
      displayManager.gdm.enable = true;
      displayManager.gdm.debug = true;
      desktopManager = {
        gnome3.enable = true;
        gnome3.debug = true;
      };
      xkbVariant = "altgr-intl";
      xkbOptions = "ctrl:nocaps";
      libinput.enable = true;
      synaptics.enable = false;

      config = ''
        Section "InputClass"
          Identifier     "Enable libinput for TrackPoint"
          MatchIsPointer "on"
          Driver         "libinput"
          Option         "ScrollMethod" "button"
          Option         "ScrollButton" "8"
        EndSection
      ''; 
    };
  };

  users = {
    extraUsers.robin = {
      isNormalUser = true;
      extraGroups = [
        "systemd-journal" "wheel" "video"
      ];
    };
    extraUsers.gdm.extraGroups = [ "gdm" ];
    extraGroups.gdm = {}; 
  };
}
```


@groxxda any ideas, does it work on your hardware?
