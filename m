From: "cyplo" <cyplo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GSConnect does not work with GDM
Date: Fri, 19 Apr 2019 22:46:38 +0000
Message-ID: <59907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59907
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi !
When using gnome extension gsconnect (both from 19.03 and unstable) it does not work when launched under Gnome3 session that was launched from GDM - both X and Wayland sessions have this problem.
It works when Gnome is launched from LightDM.

### Steps to reproduce
- install `gnomeExtensions.gsconnect`
- set
```
services = {
      desktopManager = {
        gnome3.enable = true;
      };
      displayManager.gdm= {
        enable = true;
        wayland = false;
      };
};
```
* Observe:
  * gsconnect is available from the tray menu, however clicking `mobile devices -> mobile settings` does not open any window.
  * Previously configured devices are not visible in the menu either

Only log entry concerning gsconnect I was able to find is:
```
Apr 19 23:44:22 skinnyv .gnome-shell-wr[1727]: JS ERROR: GSConnect: Gio.DBusError: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.Shell.Extensions.GSConnect was not provided by any .service files
                                               _settings/<@/etc/profiles/per-user/cyryl/share/gnome-shell/extensions/gsconnect@andyholmes.github.io/extension.js:226:21

```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.35, NixOS, 19.03.172286.8ea36d73256 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(cyryl): `""`
 - channels(root): `"nixos-19.03.172286.8ea36d73256"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Happy to help debugging here but not sure where to start. Thanks !

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59907
