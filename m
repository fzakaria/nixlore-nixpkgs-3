From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-software: Failed to activate service 'org.freedesktop.PackageKit': timed out
Date: Fri, 26 Apr 2019 16:25:08 +0000
Message-ID: <60274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60274
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Opening gnome-softwares shows this:

https://user-images.githubusercontent.com/11699655/56822005-1a559700-6850-11e9-9cb1-c528a81fa5ae.png

And the whole app is empty.

Journald logs:
```
Apr 26 18:18:35 nixos dbus-daemon[778]: [system] Failed to activate service 'org.freedesktop.PackageKit': timed out (service_start_timeout=25000ms)
Apr 26 18:18:35 nixos .gnome-software[1533]: not GsPlugin error g-dbus-error-quark:20: Error calling StartServiceByName for org.freedesktop.PackageKit: GDBus.Error:org.freedesktop.DBus.Error.TimedOut: Failed to activate service 'org.freedesktop.PackageKit': timed out (service_start_timeout=25000ms)
```
### Steps to reproduce

Use GNOME (3.32.1) on unstable.

My GNOME-related config:
```nix
  services.xserver.desktopManager.gnome3.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.displayManager.gdm.wayland = false;
  environment.gnome3.excludePackages = with pkgs.gnome3; [
    epiphany
    evolution
    gnome-maps
    accerciser
  ];
  services.gnome3.gnome-keyring.enable = true;
  services.gnome3.chrome-gnome-shell.enable = true;
  services.gnome3.gvfs.enable = true;
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre177249.dfd8f84aef1"`
 - channels(stanislas): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60274
