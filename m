From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scripted network doesn't bring bridges up
Date: Sun, 11 Nov 2018 12:24:46 +0000
Message-ID: <50208.c437665897@nixpkgs.nixlore.dev>
In-Reply-To: <50208@nixpkgs.nixlore.dev>
References: <50208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50208#issuecomment-437665897
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I think that assumption is wrong.

With just `networking.bridges.arian.interfaces = [];`
the following units are created:
```
arian-netdev.service
```
which is activated when `network-setup.service` is activated. _and will set up the interface_  However, because `network-setup.service` has no direct dependency on `arian-netdev.service`,  `network-setup.service` is not started after `nixos-rebuild switch`  _but is restarted after a reboot_.
```
$ sudo nixos-rebuild switch
$ ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: enp33s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast master arian state UP mode DEFAULT group default qlen 1000
    link/ether 30:9c:23:69:5b:d2 brd ff:ff:ff:ff:ff:ff

$ reboot
$ ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: enp33s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast master arian state UP mode DEFAULT group default qlen 1000
    link/ether 30:9c:23:69:5b:d2 brd ff:ff:ff:ff:ff:ff
3: arian: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
    link/ether 30:9c:23:69:5b:d2 brd ff:ff:ff:ff:ff:ff

```
Also to further demonstrate.  If the `interfaces` list is _not_ empty, then `network-setup.service`  _is_ restarted during `nixos-rebuild switch` and an `arian` interfaces is created,  even though there is no `networking.interfaces.arian`
```
networking.interfaces.eth0 = {};
networking.bridges.arian.interfaces = [ "eth0" ];
```
```
+ sudo /nix/store/4biplxr4plvc2xj7badbywbmx33mfn3b-nixos-system-ryzen-18.09.git.d548f51/bin/switch-to-configuration switch
stopping the following units: network-setup.service, systemd-sysctl.service
activating the configuration...
setting up /etc...
reloading user units for arian...
setting up tmpfiles
restarting the following units: dhcpcd.service
starting the following units: network-setup.service, systemd-sysctl.service
the following new units were started: arian-netdev.service, network-addresses-enp33s0.service, network-link-enp33s0.service, sys-devices-virtual-net-arian.device, sys-subsystem-net-devices-arian.device
```
```

[arian@ryzen:~/Projects/nixos-stuff]$ ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: enp33s0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast master arian state UP mode DEFAULT group default qlen 1000
    link/ether 30:9c:23:69:5b:d2 brd ff:ff:ff:ff:ff:ff
3: arian: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
    link/ether 30:9c:23:69:5b:d2 brd ff:ff:ff:ff:ff:ff
```
