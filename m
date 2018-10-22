From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider using upstream dependencies for networkd,resolved,timesyncd, machines.target, remotes.target etc
Date: Mon, 22 Oct 2018 21:07:02 +0000
Message-ID: <48840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48840
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Currently our systemd  modules only looks for upstream `units` and `wants` inside `$out/lib/systemd`
but there's actually also a whole bunch of them in `$out/share/factory/etc/systemd`
```
share/factory/etc/systemd/
share/factory/etc/systemd/coredump.conf
share/factory/etc/systemd/journal-remote.conf
share/factory/etc/systemd/journald.conf
share/factory/etc/systemd/logind.conf
share/factory/etc/systemd/network
share/factory/etc/systemd/resolved.conf
share/factory/etc/systemd/system
share/factory/etc/systemd/system/dbus-org.freedesktop.network1.service
share/factory/etc/systemd/system/dbus-org.freedesktop.resolve1.service
share/factory/etc/systemd/system/getty.target.wants
share/factory/etc/systemd/system/getty.target.wants/getty@tty1.service
share/factory/etc/systemd/system/multi-user.target.wants
share/factory/etc/systemd/system/multi-user.target.wants/machines.target
share/factory/etc/systemd/system/multi-user.target.wants/remote-fs.target
share/factory/etc/systemd/system/multi-user.target.wants/systemd-networkd.service
share/factory/etc/systemd/system/multi-user.target.wants/systemd-resolved.service
share/factory/etc/systemd/system/network-online.target.wants
share/factory/etc/systemd/system/network-online.target.wants/systemd-networkd-wait-online.service
share/factory/etc/systemd/system/sockets.target.wants
share/factory/etc/systemd/system/sockets.target.wants/systemd-networkd.socket
share/factory/etc/systemd/system/sysinit.target.wants
share/factory/etc/systemd/system/sysinit.target.wants/systemd-timesyncd.service
share/factory/etc/systemd/system.conf
share/factory/etc/systemd/timesyncd.conf
share/factory/etc/systemd/user
share/factory/etc/systemd/user.conf
share/factory/etc/systemd/xdg
share/factory/etc/systemd/xdg/systemd
share/factory/etc/systemd/xdg/systemd/user
```
The original distinction is that the former correspond to units that upstream puts in `/usr/lib/systemd` (which is 'immutable') and can thus *not* be disabled by typing `systemctl disable <unit-name>` whilst the latter are put in `/etc/systemd` which is 'mutable' and _can_ be disabled by typing `systemctl disable <unit-name>`

We don't really have this distinction as everything is immutable in NixOS. However, `networkd`, for example, is _not_ enabled by default and we would want to keep it that way for now.

Currently, we manually set these dependencies  in the NixOS modules  for  `networkd, timesyncd` and friends. However, it's probably a bit less error prone if we just use the upstream versions.

This would involve changing the `nixos/systemd` module to also look for `unit` and `wants` files inside this `$out/share/etc/factory` folder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48840
