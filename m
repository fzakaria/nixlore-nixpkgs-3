From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dbus: remove system.path from services.dbus.packages
Date: Wed, 25 Nov 2026 06:27:52 +0000
Message-ID: <592854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592854
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125062752.vie6VqvDOWm2GalJocqaX--oHTx4v0dz9iZm8S_IAxM@z>

`services.dbus.packages` [includes](https://github.com/NixOS/nixpkgs/blob/4a8659832abc65bc4623cbddef21b4c06a8d6f0f/nixos/modules/services/system/dbus.nix#L150) `system.path` unconditionally, which has a few downsides:

- Any package in environment.systemPackages that ships share/dbus-1/system.d or system-services gets loaded by the system bus automatically (unlike services.udev.packages, which requires explicit opt-in).
- Packages that already set services.dbus.packages end up listed twice (causing the duplicate name warnings in https://github.com/NixOS/nixpkgs/issues/303078).
    * Fixed elsewhere.

We can't just drop it immediately because some modules still rely on it, e.g. systemd, pulseaudio, some KDE stuff, and likely lots more.

Rough plan:
- [ ] Add an opt-out option (services.dbus.includeSystemPath, default true)
- [ ] Audit and fix modules that are missing services.dbus.packages
  - [ ] `nixos/systemd` (`systemd`)
  - [ ] `nixos/pulseaudio` (`pulseaudio`)
  - [ ] `nixos/connman` (`connman`)
  - [ ] `nixos/bolt` (`bolt`)
  - [ ] `nixos/tlp` (`tlp-pd`)
  - [ ] `nixos/usbguard` (`usbguard`)
  - [ ] `nixos/inputplumber` (`inputplumber`)
  - [ ] `nixos/powerstation` (`powerstation`)
  - [ ] `nixos/plasma6` (12 KDE packages: `drkonqi`, `kauth`, `kde-inotify-survey`, `kdeplasma-addons`, `kinfocenter`, `kio-admin`, `ktexteditor`, `kwalletmanager`, `libksysguard`, `plasma-desktop`, `plasma-workspace`, `powerdevil`)
  - [ ] `nixos/cinnamon` (`cinnamon-settings-daemon`)
  - [ ] `nixos/mate` (`mate-applets`, `mate-settings-daemon`)
  - [ ] `nixos/cosmic` (`cosmic-applets`)
  - [ ] `nixos/gnome` (`panelModulePackages` / `gnome-applets`)
  - [ ] `nixos/k3b` (`kdePackages.k3b`)
  - [ ] `nixos/xpra` (`xpra`)
- [ ] Flip the default to false (breaking change; release notes)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592854
