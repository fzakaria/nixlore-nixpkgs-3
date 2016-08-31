From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS switches to a terminal from X11 on switch
Date: Wed, 31 Aug 2016 13:12:38 +0000
Message-ID: <18158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18158
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As discussed in mailing list, NixOS sometimes suddenly switches to a text terminal from X11 on switch. When working with multiple monitors, it's more bizzare: one monitor switches and other continues to show X11 but mouse is inaccessible (you can go back to X11 with `C-M-F1 C-M-F7`). For me, also, after some time if this occured a sudden graceful reboot happens.
### Steps to reproduce
1. You should be in X11;
2. You should switch from a different enough revision;
3. Run `nixos-rebuild swtich` and wait till it comletes;
4. Observe terminal.
## Technical details
- Nixpkgs revision: f19c961b4e461da045f2e72e73701059e5117be0

Restarted services:

```
stopping the following units: acpid.service, alsa-store.service, audit.service, autofs.service, avahi-daemon.service, bumblebeed.service, chronyd.service, colord.service, cups-browsed.service, cups.service, dbus-org.bluez.service, gpm.service, idmapd.service, kmod-static-nodes.service, logmein-hamachi.service, nat.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nix-gc.timer, nscd.service, postgresql.service, rngd.service, rpcbind.service, rtkit-daemon.service, statd.service, systemd-journald.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd.service, thermald.service, tlp.service, upower.service, wpa_supplicant.service
Warning: Stopping nix-daemon.service, but it can still be activated by:
  nix-daemon.socket
Warning: Stopping systemd-journald.service, but it can still be activated by:
  systemd-journald-dev-log.socket
  systemd-journald-audit.socket
  systemd-journald.socket
Warning: Stopping systemd-udevd.service, but it can still be activated by:
  systemd-udevd-kernel.socket
  systemd-udevd-control.socket
NOT restarting the following changed units: display-manager.service, getty@tty1.service, systemd-backlight@backlight:intel_backlight.service, systemd-backlight@leds:tpacpi::kbd_backlight.service, systemd-journal-flush.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-tmpfiles-setup.service, systemd-update-utmp.service, systemd-user-sessions.service, user@1000.service, user@175.service
activating the configuration...
setting up /etc...
restarting systemd...
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, sys-fs-fuse-connections.mount, sys-kernel-debug.mount
restarting the following units: polkit.service, sshd.service, systemd-logind.service
starting the following units: acpid.service, alsa-store.service, audit.service, autofs.service, avahi-daemon.service, bumblebeed.service, chronyd.service, colord.service, cups-browsed.service, cups.service, dbus-org.bluez.service, gpm.service, idmapd.service, kmod-static-nodes.service, logmein-hamachi.service, nat.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nix-gc.timer, nscd.service, postgresql.service, rngd.service, rpcbind.service, rtkit-daemon.service, statd.service, systemd-journald.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd.service, thermald.service, tlp.service, upower.service, wpa_supplicant.service
the following new units were started: NetworkManager-dispatcher.service, systemd-hostnamed.service
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18158
