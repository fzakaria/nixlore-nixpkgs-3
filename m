From: "glasserc" <glasserc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot log in using gdm to a GNOME3 session
Date: Tue, 26 Jun 2018 02:40:25 +0000
Message-ID: <42600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42600
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to log into a GNOME3 session with these settings fails:

```
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.debug = true;
  services.xserver.displayManager.gdm.wayland = false;
```

When I authenticate, the widget fades out as though to start a GNOME session, but then I get kicked right back to the display manager.

There is a log message saying `sh: pkexec: command not found` and another that says `gdm-x-session[4234]: could not start dbus-daemon: Failed to execute child process “dbus-daemon” (No such file or directory)`, but I'm not sure if either of those is related.


### Steps to reproduce

Here is my [configuration.nix](https://github.com/NixOS/nixpkgs/files/2135353/configuration.nix.txt), but I think the relevant bits are:

```
  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us,us";
  services.xserver.xkbVariant = "dvorak,";
  services.xserver.xkbOptions = "caps:ctrl_modifier,compose:ralt";

  # Enable touchpad support.
  services.xserver.libinput.enable = true;

  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.debug = true;
  services.xserver.displayManager.gdm.wayland = true;

  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  services.gnome3.chrome-gnome-shell.enable = true;
```

## Technical details

journalctl: [gdm.log](https://github.com/NixOS/nixpkgs/files/2135342/gdm.log)

nix-info:

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.09pre143771.a8c71037e04 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(ethan): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42600
