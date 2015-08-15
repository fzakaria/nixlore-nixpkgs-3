From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd service sometimes fail immediately after system update
Date: Sat, 15 Aug 2015 20:33:48 +0000
Message-ID: <9266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9266
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen several times that `nixos-rebuild switch --upgrade` (if the upgrade is "big enough") can cause libvirtd to fail.

Here is one from today (updating on the 14.12 branch):

```
$ sudo nixos-rebuild switch --upgrade
...
stopping the following units: accounts-daemon.service, alsa-store.service, apcupsd.service, avahi-daemon.service, collectd.service, cpufreq.service, cron.service, cupsd.service, dbus-org.bluez.service, fail2ban.service, idmapd.service, kmod-static-nodes.service, libvirtd.service, lighttpd.service, lttng-sessiond.service, mountd.service, munin-node.service, mysql.service, network-addresses-vboxnet0.service, network-link-vboxnet0.service, network-local-commands.service, network-manager.service, network-setup.service, nfsd.service, nix-daemon.service, nscd.service, ntpd.service, phpfpm.service, postfix.service, rngd.service, rpcbind.service, rtkit-daemon.service, samba-nmbd.service, samba-smbd.service, samba-winbindd.service, statd.service, systemd-fsck@dev-disk-by\x2dlabel-3tb.service, systemd-logind.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd.service, systemd-vconsole-setup.service, transmission.service, udisks2.service, upower.service, vboxnet0.service
Warning: Stopping nix-daemon.service, but it can still be activated by:
  nix-daemon.socket
Warning: Stopping systemd-udevd.service, but it can still be activated by:
  systemd-udevd-control.socket
  systemd-udevd-kernel.socket
NOT restarting the following changed units: display-manager.service, docker.service, getty@tty1.service, libvirt-guests.service, systemd-backlight@backlight:acpi_video0.service, systemd-journal-flush.service, systemd-journald.service, systemd-random-seed.service, systemd-remount-fs.service, systemd-rfkill@rfkill0.service, systemd-rfkill@rfkill1.service, systemd-tmpfiles-setup.service, systemd-update-utmp.service, systemd-user-sessions.service, user@1000.service
activating the configuration...
setting up /etc...
regenerating udev hardware database...
restarting systemd...
reloading the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, sys-fs-fuse-connections.mount, sys-kernel-debug.mount
restarting the following units: polkit.service, sshd.service
starting the following units: accounts-daemon.service, alsa-store.service, apcupsd.service, avahi-daemon.service, collectd.service, cpufreq.service, cron.service, cupsd.service, dbus-org.bluez.service, fail2ban.service, idmapd.service, kmod-static-nodes.service, libvirtd.service, lighttpd.service, lttng-sessiond.service, mountd.service, munin-node.service, mysql.service, network-addresses-vboxnet0.service, network-link-vboxnet0.service, network-local-commands.service, network-manager.service, network-setup.service, nfsd.service, nix-daemon.service, nscd.service, ntpd.service, phpfpm.service, postfix.service, rngd.service, rpcbind.service, rtkit-daemon.service, samba-nmbd.service, samba-smbd.service, samba-winbindd.service, statd.service, systemd-fsck@dev-disk-by\x2dlabel-3tb.service, systemd-logind.service, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd.service, systemd-vconsole-setup.service, transmission.service, udisks2.service, upower.service, vboxnet0.service
Job for libvirtd.service failed. See "systemctl status libvirtd.service" and "journalctl -xe" for details.
warning: the following units failed: libvirtd.service

● libvirtd.service - Libvirt Virtual Machine Management Daemon
   Loaded: loaded (/nix/store/ki79vzinr574xapxaqcnd651jsrbaxsq-unit-libvirtd.service/libvirtd.service)
   Active: failed (Result: exit-code) since Sat 2015-08-15 22:22:41 CEST; 21ms ago
  Process: 5234 ExecStartPost=/nix/store/xsza8xnzsvq3cf39a10pgzy3wdp60r71-unit-script/bin/libvirtd-post-start (code=exited, status=1/FAILURE)
  Process: 4992 ExecStart=libvirtd --config /nix/store/gp47p1sd95xsqz1yswymm99zrazphf6g-libvirtd.conf --daemon (code=exited, status=0/SUCCESS)
  Process: 4455 ExecStartPre=/nix/store/3dqlp3smmqs4jdjnm6na9wq92kc39n2f-unit-script/bin/libvirtd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 1984 (code=exited, status=0/SUCCESS)

Aug 15 22:22:39 mini libvirtd-post-start[5234]: error: failed to connect to the hypervisor
Aug 15 22:22:39 mini libvirtd-post-start[5234]: error: no valid connection
Aug 15 22:22:39 mini libvirtd-post-start[5234]: error: Failed to connect socket to '/var/run/libvirt/libvirt-sock': Connection refused
Aug 15 22:22:40 mini libvirtd-post-start[5234]: error: failed to connect to the hypervisor
Aug 15 22:22:40 mini libvirtd-post-start[5234]: error: no valid connection
Aug 15 22:22:40 mini libvirtd-post-start[5234]: error: Failed to connect socket to '/var/run/libvirt/libvirt-sock': Connection refused
Aug 15 22:22:41 mini systemd[1]: libvirtd.service: control process exited, code=exited status=1
Aug 15 22:22:41 mini systemd[1]: Failed to start Libvirt Virtual Machine Management Daemon.
Aug 15 22:22:41 mini systemd[1]: Unit libvirtd.service entered failed state.
Aug 15 22:22:41 mini systemd[1]: libvirtd.service failed.
warning: error(s) occured while switching to the new configuration
```

This one fixed itself with one additional `sudo systemctl restart libvirtd`. But I've also had this error where this manual workaround did not work, and I've simply rebooted the machine :-(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9266
