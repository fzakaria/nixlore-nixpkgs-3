From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GTK themes and icons can be selected, but not loading.
Date: Sun, 28 Feb 2016 09:18:58 +0000
Message-ID: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info
- System: `16.03pre77568.40c586b (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.03pre77568.40c586b"`
- XFCE version: `Xfce 4.12.1`
## Describe your issue here

Imagine some casual user. Person who likes to have full-fledged desktop environment, but no too polluted, like XFCE is. He also cares a lot about appearance of his desktop, so he got an idea to find some icon and GTK themes to make his UI look a bit better. But after installing `arc-gtk-theme` and `elementary-icon-theme` nothing went like he'd expected to.
### Expected result

When user runs `xfce4-appearance settings` and chooses "Style" tab, changing to any style results in reloading GTK style in every running app (if app doesn't support DBus messages or is run as root, it might be restarted to apply this), same thing with "Icons".
### Actual result

After choosing 3rd party theme, like previously mentioned Arc, it keeps selected, but falls back to default Raleigh one, without any message about what the hell happened right now. But after rebooting, theme is applied correctly (only if installed as `systemPackages`). Logging off and on doesn't help.
The icon theme doesn't apply even after reboot, and `xfce4-appearance-settings` shows red triangle on selected icon theme, with information about missing icon cache, which can't be regenerated manually, because `/run/current-system/sw/` is read-only.
### Steps to reproduce
- Install  NixOS with standard, automatically generated configuration, just add:

```
services.xserver.desktopManager.xterm.enable = false;
services.xserver.desktopManager.xfce.enable = true;
services.xserver.displayManager.lightdm.enable = true;
```
- As user, run:

```
# adding to systemPackages in configuration.nix was tested too with same effect
nix-env -i arc-gtk-theme elementary-icon-theme
xfce4-appearance-settings
```
- Be lost and try to figure how it can be fixed. I think icon themes should have post-install hook to run `gtk-update-icon-cache`, but I'm not sure what's happening with GTK themes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13537
