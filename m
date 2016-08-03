From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd service, degrated systemd dependencies
Date: Wed, 03 Aug 2016 14:55:20 +0000
Message-ID: <16090.c237260762@nixpkgs.nixlore.dev>
In-Reply-To: <16090@nixpkgs.nixlore.dev>
References: <16090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16090#issuecomment-237260762
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda 

now the output but without the following two lines:

~~systemd.services.hostapd.wantedBy= [ "multi-user.target" ];~~
~~systemd.services.hostapd.after = [ "sys-subsystem-net-devices-wlp4s0.device" "nat.service" "bind.service" "dhcpd.service" ];~~

# configuration.nix

```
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
   Loaded: loaded (/nix/store/ac1i3ywzxm809sjvmqikvacbgf33zi5s-unit-br0-netdev.service/br0-netdev.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2016-08-03 16:47:44 CEST; 2min 0s ago
  Process: 891 ExecStart=/nix/store/w9qj52sl052fnm3g35hcp8k8khhkv99a-unit-script/bin/br0-netdev-start (code=exited, status=2)
 Main PID: 891 (code=exited, status=2)

Aug 03 16:47:43 apu-nixi systemd[1]: Starting Bridge Interface br0...
Aug 03 16:47:43 apu-nixi br0-netdev-start[891]: Removing old bridge br0...
Aug 03 16:47:43 apu-nixi br0-netdev-start[891]: Adding bridge br0...
Aug 03 16:47:44 apu-nixi br0-netdev-start[891]: RTNETLINK answers: Operation not supported
Aug 03 16:47:44 apu-nixi systemd[1]: br0-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 03 16:47:44 apu-nixi systemd[1]: Failed to start Bridge Interface br0.
Aug 03 16:47:44 apu-nixi systemd[1]: br0-netdev.service: Unit entered failed state.
Aug 03 16:47:44 apu-nixi systemd[1]: br0-netdev.service: Failed with result 'exit-code'.
```

# journalctl -u br0-netdev.service

```
-- Reboot --
Aug 03 16:47:43 apu-nixi systemd[1]: Starting Bridge Interface br0...
Aug 03 16:47:43 apu-nixi br0-netdev-start[891]: Removing old bridge br0...
Aug 03 16:47:43 apu-nixi br0-netdev-start[891]: Adding bridge br0...
Aug 03 16:47:44 apu-nixi br0-netdev-start[891]: RTNETLINK answers: Operation not supported
Aug 03 16:47:44 apu-nixi systemd[1]: br0-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Aug 03 16:47:44 apu-nixi systemd[1]: Failed to start Bridge Interface br0.
Aug 03 16:47:44 apu-nixi systemd[1]: br0-netdev.service: Unit entered failed state.
Aug 03 16:47:44 apu-nixi systemd[1]: br0-netdev.service: Failed with result 'exit-code'.
```

# systemctl cat br0-netdev.service

```
# /nix/store/ac1i3ywzxm809sjvmqikvacbgf33zi5s-unit-br0-netdev.service/br0-netdev.service
[Unit]
After=network-pre.target mstpd.service sys-subsystem-net-devices-enp1s0.device sys-subsystem-net-devices-wlp4s0.device network-addresses-enp1s0.service network-link-enp1s0.service network-addresses-wlp4s0.se
Before=network-interfaces.target sys-subsystem-net-devices-br0.device
BindsTo=sys-subsystem-net-devices-enp1s0.device sys-subsystem-net-devices-wlp4s0.device
Description=Bridge Interface br0

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/6c9w544nky66z8ax5rzh941cl6rv0j9c-glibc-locales-2.23/lib/locale/locale-archive"
Environment="PATH=/nix/store/vcd3l2xdfffsbkk5i234zbdq2552w832-iproute2-4.3.0/bin:/nix/store/w8vzn0lsahbd9sfh0v30x65qwq6xrpa8-coreutils-8.25/bin:/nix/store/l65knk24c08q0lwdcf0yyh7x6l5shhqj-findutils-4.4.2/bin
Environment="TZDIR=/nix/store/8qmj1pz36ky95r25c74w6dx48vck3i3b-tzdata-2016e/share/zoneinfo"



ExecStart=/nix/store/w9qj52sl052fnm3g35hcp8k8khhkv99a-unit-script/bin/br0-netdev-start 
ExecStopPost=/nix/store/9v82lg0lhjqq7xaix6063bq3wdvv480f-unit-script/bin/br0-netdev-post-stop
RemainAfterExit=true
Type=oneshot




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

x is actually a red dot
```

# systemctl list-dependencies network.target

```
x ├─br0-netdev.service
● ├─dhcpcd.service
x ├─hostapd.service
● ├─network-local-commands.service
● ├─network-setup.service
● ├─network-interfaces.target
● └─network-pre.target
●   └─firewall.service

x is actually a red dot

```
