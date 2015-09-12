From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "nixos-rebuild switch" (seemingly) kills networking
Date: Sat, 12 Sep 2015 22:27:44 +0000
Message-ID: <9821.c139825255@nixpkgs.nixlore.dev>
In-Reply-To: <9821@nixpkgs.nixlore.dev>
References: <9821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9821#issuecomment-139825255
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another data point, this one _without_ any issue. This is updating another NixOS machine on my LAN:

```
$ sudo nixos-rebuild switch -Q
...
updating GRUB 2 menu...
stopping the following units: ModemManager.service, accounts-daemon.service, alsa-store.service, avahi-daemon.service, cpufreq.service, cron.service, cups-browsed.service, cups.service, dbus-org.bluez.service, fail2ban.service, kmod-static-nodes.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nscd.service, ntpd.service, rtkit-daemon.service, samba-nmbd.service, samba-smbd.service, samba-winbindd.service, systemd-logind.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd.service, systemd-vconsole-setup.service, udisks2.service, upower.service, wpa_supplicant.service
Warning: Stopping nix-daemon.service, but it can still be activated by:
  nix-daemon.socket
Warning: Stopping systemd-udevd.service, but it can still be activated by:
  systemd-udevd-control.socket
  systemd-udevd-kernel.socket
NOT restarting the following changed units: display-manager.service, getty@tty1.service, systemd-backlight@backlight:intel_backlight.service, systemd-journal-flush.service, systemd-journald.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-rfkill@rfkill0.service, systemd-tmpfiles-setup.service, systemd-update-utmp.service, systemd-user-sessions.service, user@1000.service
activating the configuration...
setting up /etc...
regenerating udev hardware database...
restarting systemd...
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, sys-fs-fuse-connections.mount, sys-kernel-debug.mount
restarting the following units: polkit.service, sshd.service
starting the following units: ModemManager.service, accounts-daemon.service, alsa-store.service, avahi-daemon.service, cpufreq.service, cron.service, cups-browsed.service, cups.service, dbus-org.bluez.service, fail2ban.service, kmod-static-nodes.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nscd.service, ntpd.service, rtkit-daemon.service, samba-nmbd.service, samba-smbd.service, samba-winbindd.service, systemd-logind.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd.service, systemd-vconsole-setup.service, udisks2.service, upower.service, wpa_supplicant.service
the following new units were started: NetworkManager-dispatcher.service
$
```

Ssh session works fine at this point, even with restarting/reloading of dbus, polkit and sshd.
