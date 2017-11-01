From: "jeremy-moschner" <jeremy-moschner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Physical interface attached to openvswitch bridge is not brought up on boot (NixOS 17.09)
Date: Wed, 01 Nov 2017 04:45:56 +0000
Message-ID: <31070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31070
X-GitHub-Login: jeremy-moschner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm setting up a new NixOS server and trying to replicate the old functionality I had in Ubuntu.

I have three bridges and two of which have physical interfaces attached:
```
    Bridge "ovsbr2"
        Port "ovsbr2"
            Interface "ovsbr2"
                type: internal
    Bridge "ovsbr1"
        Port "enp0s20f3"
            Interface "enp0s20f3"
        Port "ovsbr1"
            Interface "ovsbr1"
                type: internal
    Bridge "ovsbr0"
        Port "enp0s20f1"
            Interface "enp0s20f1"
        Port "ovsbr0"
            Interface "ovsbr0"
                type: internal
```
This config is defined purely within openvswitch (there is nothing in NixOS' configuration file other than to enable the openvswitch service).  I set an IPv4 address on the bridge itself so I can SSH into the machine
```
  networking.enableIPv6 = false;
  networking.defaultGateway = "192.168.1.1";
  networking.nameservers = [ "208.67.222.222" "208.67.220.220" ];
  networking.interfaces.ovsbr0.ipAddress = "192.168.1.15";
  networking.interfaces.ovsbr0.prefixLength = 24;
  virtualisation.vswitch.enable = true;
```
Every time I reboot the server, the physical interface attached to ovsbr0 (enp0s20f1) will remain down until I manually force it up (eg, `ifconfig enp0s20f1 up`).  ovsbr0 itself is up (while the others are down).  I see the same state on enp0s20f3 as well:
```
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
2: enp0s20f0: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 00:25:90:82:92:b4 brd ff:ff:ff:ff:ff:ff
3: enp0s20f1: <BROADCAST,MULTICAST> mtu 1500 qdisc noop master ovs-system state DOWN group default qlen 1000
    link/ether 00:25:90:82:92:b5 brd ff:ff:ff:ff:ff:ff
4: enp0s20f2: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 00:25:90:82:92:b6 brd ff:ff:ff:ff:ff:ff
5: enp0s20f3: <BROADCAST,MULTICAST> mtu 1500 qdisc noop master ovs-system state DOWN group default qlen 1000
    link/ether 00:25:90:82:92:b7 brd ff:ff:ff:ff:ff:ff
6: ovs-system: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 9e:da:fe:61:59:4b brd ff:ff:ff:ff:ff:ff
7: ovsbr0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc noqueue state UNKNOWN group default qlen 1000
    link/ether 00:25:90:82:92:b5 brd ff:ff:ff:ff:ff:ff
    inet 192.168.1.15/24 scope global ovsbr0
       valid_lft forever preferred_lft forever
8: ovsbr1: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 00:25:90:82:92:b7 brd ff:ff:ff:ff:ff:ff
9: ovsbr2: <BROADCAST,MULTICAST> mtu 1500 qdisc noop state DOWN group default qlen 1000
    link/ether 92:de:5d:49:a6:4e brd ff:ff:ff:ff:ff:ff
10: virbr0: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc noqueue state DOWN group default qlen 1000
    link/ether 52:54:00:5d:2b:f5 brd ff:ff:ff:ff:ff:ff
    inet 192.168.122.1/24 brd 192.168.122.255 scope global virbr0
       valid_lft forever preferred_lft forever
11: virbr0-nic: <BROADCAST,MULTICAST> mtu 1500 qdisc pfifo_fast master virbr0 state DOWN group default qlen 1000
    link/ether 52:54:00:5d:2b:f5 brd ff:ff:ff:ff:ff:ff
```
The server is attached to a switch running MST, while ovsbr0 runs RSTP:
```
[root@virt-host:~]# ovs-vsctl get Bridge ovsbr0 other_config
{rstp-priority="8192"}

[root@virt-host:~]# ovs-vsctl get Bridge ovsbr0 rstp_enable
true
```
Those of you who know networking will be aware that switches typically listen on an interface for at least 10 to 15 seconds to see what that BPDUs are being received (to make sure there is not an L2 loop) before they move to a forwarding state.  However, I have tried tuning this (in Cisco parlance, this is the "forward-time" for a VLAN) and see no difference whatsoever - the physical interface goes down as soon as the NixOS config build is selected in GRUB.

I suspect that this might be a timing/dependency issue with the systemd units, but I'd welcome suggestions for how to make this work reliably.

Also, as a side note, I'd prefer to declare the openvswitch config in NixOS's config file, but currently I can't see anyway to do this.

Some additional details:
```
[root@virt-host:~]# nixos-version
17.09.1919.6698e68aee (Hummingbird)

[root@virt-host:~]# nix-env --version
nix-env (Nix) 1.11.15

[root@virt-host:~]# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09.1919.6698e68aee"

[root@virt-host:~]# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31070
