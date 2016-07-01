From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Fri, 01 Jul 2016 09:26:19 +0000
Message-ID: <16090.c229901076@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-229901076
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda 

# configuration.nix

```
  systemd.services.hostapd.wantedBy= [ "multi-user.target" ];
  systemd.services.hostapd.after = [ "sys-subsystem-net-devices-wlp4s0.device" "nat.service" "bind.service" "dhcpd.service" ];

  services.hostapd = {
    enable = true;
    wpaPassphrase = pw.wpaPassphrase;
    interface = "wlp4s0";
    ssid="flux";
  };
```

# systemctl status br0-netdev.service

```
systemctl status br0-netdev.service                                                                       ~
● br0-netdev.service - Bridge Interface br0
   Loaded: loaded (/nix/store/qg3vglcr6pmq15hsjjrj6w6gvglh296j-unit-br0-netdev.service/br0-netdev.service; bad; vendor pres
   Active: active (exited) since Fri 2016-07-01 11:15:45 CEST; 2min 42s ago
  Process: 710 ExecStart=/nix/store/1n622x4m2q7gc0mijd0v5h50ky633q3d-unit-script/bin/br0-netdev-start (code=exited, status=
 Main PID: 710 (code=exited, status=0/SUCCESS)
   CGroup: /system.slice/br0-netdev.service

Jul 01 11:15:44 apu-nixi systemd[1]: Starting Bridge Interface br0...
Jul 01 11:15:44 apu-nixi br0-netdev-start[710]: Removing old bridge br0...
Jul 01 11:15:44 apu-nixi br0-netdev-start[710]: Adding bridge br0...
Jul 01 11:15:45 apu-nixi systemd[1]: Started Bridge Interface br0.

```

# journalctl -u br0-netdev.service

```
-- Reboot --
Jul 01 11:15:44 apu-nixi systemd[1]: Starting Bridge Interface br0...
Jul 01 11:15:44 apu-nixi br0-netdev-start[710]: Removing old bridge br0...
Jul 01 11:15:44 apu-nixi br0-netdev-start[710]: Adding bridge br0...
Jul 01 11:15:45 apu-nixi systemd[1]: Started Bridge Interface br0.

```

# systemctl cat br0-netdev.service

```
# /nix/store/qg3vglcr6pmq15hsjjrj6w6gvglh296j-unit-br0-netdev.service/br0-netdev.service
[Unit]
After=network-pre.target mstpd.service sys-subsystem-net-devices-enp1s0.device sys-subsystem-net-devices-wlp4s0.device netw
Before=network-interfaces.target sys-subsystem-net-devices-br0.device
BindsTo=sys-subsystem-net-devices-enp1s0.device sys-subsystem-net-devices-wlp4s0.device
Description=Bridge Interface br0

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/0hjq5fy6ghbkzwdwszvy5k8hm31i5fcz-glibc-locales-2.23/lib/locale/locale-archive"
Environment="PATH=/nix/store/azal5a1w3l4kwrkwjrxva1mflw8cga27-iproute2-4.3.0/bin:/nix/store/lphk3qrh53kv2j69b3sry5jmhfbrz1n
Environment="TZDIR=/nix/store/majymj6knc0j74rrp7m6mlrrmr5h4wqa-tzdata-2015g/share/zoneinfo"



ExecStart=/nix/store/1n622x4m2q7gc0mijd0v5h50ky633q3d-unit-script/bin/br0-netdev-start 
ExecStopPost=/nix/store/74g07gm4zdi3d2jak0q2xc863gpxjhg7-unit-script/bin/br0-netdev-post-stop
RemainAfterExit=true
Type=oneshot
```

# systemctl list-dependencies --after br0-netdev.service (my fixed hostapd.service)

```
br0-netdev.service
x ├─mstpd.service
x ├─network-addresses-enp1s0.service
x ├─network-addresses-wlp4s0.service
x ├─network-link-enp1s0.service
x ├─network-link-wlp4s0.service
● ├─sys-subsystem-net-devices-enp1s0.device
● ├─sys-subsystem-net-devices-wlp4s0.device
● ├─system.slice
● ├─systemd-journald.socket
● ├─basic.target
● │ ├─-.mount
x │ ├─tmp.mount
● │ ├─paths.target
● │ │ ├─systemd-ask-password-console.path
● │ │ └─systemd-ask-password-wall.path
● │ ├─slices.target
● │ │ ├─-.slice
● │ │ ├─system.slice
● │ │ └─user.slice
● │ ├─sockets.target
● │ │ ├─dbus.socket
● │ │ ├─nix-daemon.socket
x │ │ ├─syslog.socket
● │ │ ├─systemd-initctl.socket
● │ │ ├─systemd-journald-audit.socket
● │ │ ├─systemd-journald-dev-log.socket
● │ │ ├─systemd-journald.socket
● │ │ ├─systemd-udevd-control.socket
● │ │ └─systemd-udevd-kernel.socket
● │ └─sysinit.target
● │   ├─dev-hugepages.mount
● │   ├─dev-mqueue.mount
x │   ├─emergency.service
● │   ├─kmod-static-nodes.service
x │   ├─sys-fs-fuse-connections.mount
x │   ├─sys-kernel-config.mount
● │   ├─sys-kernel-debug.mount
● │   ├─systemd-journald.service
● │   ├─systemd-modules-load.service
● │   ├─systemd-random-seed.service
● │   ├─systemd-sysctl.service
● │   ├─systemd-tmpfiles-setup-dev.service
x │   ├─systemd-udev-settle.service
● │   ├─systemd-udev-trigger.service
● │   ├─systemd-udevd.service
● │   ├─systemd-update-utmp.service
● │   ├─systemd-vconsole-setup.service
x │   └─emergency.target
x │     └─emergency.service
● ├─network-pre.target
● │ └─firewall.service
● └─sysinit.target
●   ├─dev-hugepages.mount
●   ├─dev-mqueue.mount
x   ├─emergency.service
●   ├─kmod-static-nodes.service
x   ├─sys-fs-fuse-connections.mount
x   ├─sys-kernel-config.mount
●   ├─sys-kernel-debug.mount
●   ├─systemd-journald.service
●   ├─systemd-modules-load.service
●   ├─systemd-random-seed.service
●   ├─systemd-sysctl.service
●   ├─systemd-tmpfiles-setup-dev.service
x   ├─systemd-udev-settle.service
●   ├─systemd-udev-trigger.service
●   ├─systemd-udevd.service
●   ├─systemd-update-utmp.service
●   ├─systemd-vconsole-setup.service
x   └─emergency.target
x     └─emergency.service

x marks a red dot
```

# systemctl list-dependencies network.target

```
● ├─br0-netdev.service
● ├─dhcpcd.service
● ├─hostapd.service
● ├─network-local-commands.service
● ├─network-setup.service
● ├─network-interfaces.target
● └─network-pre.target
●   └─firewall.service
```
