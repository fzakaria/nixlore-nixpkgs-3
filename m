From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway crashed after `nixos-rebuild switch`
Date: Fri, 29 Nov 2019 12:57:42 +0000
Message-ID: <74626.c559781856@nixpkgs.nixlore.dev>
In-Reply-To: <74626@nixpkgs.nixlore.dev>
References: <74626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74626#issuecomment-559781856
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Result

This crash is reproducible and the regression is caused by 89806e95363f06869c9de18586e32c8ef65bd2fd.

When I switch from e89b21504f3e61e535229afa0b121defb52d2a50 to 0ee0489d42e6f0df5991113caee6feae97bca057 both `dbus.service` and `dbus.socket` will be stopped:

```
[root@quorra:/var/nixpkgs]# nixos-rebuild dry-activate 2>&1 | grep dbus
would stop the following units: alsa-store.service, audit.service, avahi-daemon.service, avahi-daemon.socket, cups-browsed.service, cups.service, cups.socket, dbus.service, dbus.socket, gollum.service, jupyter.service, kmod-static-nodes.service, monetdb.service, mysql.service, network-local-commands.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, resolvconf.service, sks-db.service, systemd-binfmt.service, systemd-coredump.service, systemd-coredump.socket, systemd-initctl.service, systemd-initctl.socket, systemd-journald-audit.service, systemd-journald-audit.socket, systemd-journald-dev-log.service, systemd-journald-dev-log.socket, systemd-journald.service, systemd-journald.socket, systemd-modules-load.service, systemd-rfkill.service, systemd-rfkill.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.service, systemd-udevd-control.socket, systemd-udevd-kernel.service, systemd-udevd-kernel.socket, systemd-udevd.service
would start the following units: alsa-store.service, audit.service, avahi-daemon.socket, cups-browsed.service, cups.socket, dbus.socket, gollum.service, jupyter.service, kmod-static-nodes.service, monetdb.service, mysql.service, network-local-commands.service, network-setup.service, nix-daemon.socket, nscd.service, resolvconf.service, sks-db.service, systemd-binfmt.service, systemd-coredump.socket, systemd-initctl.socket, systemd-journald-audit.socket, systemd-journald-dev-log.socket, systemd-journald.socket, systemd-modules-load.service, systemd-rfkill.socket, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket
would reload the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount, tmp.mount
```

But without 89806e95363f06869c9de18586e32c8ef65bd2fd (cc #73871) this will not happen:

```
[root@quorra:/var/nixpkgs]# git revert 89806e95363f06869c9de18586e32c8ef65bd2fd
[master 2010034a6bc] Revert "nixos/switch-to-configuration: restart changed socket units"
 1 file changed, 1 insertion(+), 11 deletions(-)

[root@quorra:/var/nixpkgs]# nixos-rebuild dry-activate 2>&1 | grep dbus
  /nix/store/n5s71dizh5p2rfqxj6kxpk0iz5csnwzz-dbus-1.drv
  /nix/store/0kadlpbqay29h2h5mq17mdkwi7mj0c2w-unit-dbus.service.drv
  /nix/store/1bvw496bvvjya8pl2yxhr2kr3ia65fql-unit-dbus.service.drv
building '/nix/store/n5s71dizh5p2rfqxj6kxpk0iz5csnwzz-dbus-1.drv'...
building '/nix/store/0kadlpbqay29h2h5mq17mdkwi7mj0c2w-unit-dbus.service.drv'...
building '/nix/store/1bvw496bvvjya8pl2yxhr2kr3ia65fql-unit-dbus.service.drv'...
would reload the following units: dbus.service, dev-hugepages.mount, dev-mqueue.mount, firewall.service, sys-kernel-debug.mount, tmp.mount
```

# Impact

man systemd.unit:
> Requires=
>     Configures requirement dependencies on other units. If this unit gets activated, the units listed here will be activated as well. If one of the other units fails to activate, and an ordering dependency After= on the failing unit is set, this unit will not be started. **Besides, with or without specifying After=, this unit will be stopped if one of the other units is explicitly stopped.**

man systemd.service:
> Services with Type=dbus set automatically acquire dependencies of type Requires= and After= on dbus.socket.
