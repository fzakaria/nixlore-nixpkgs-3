From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bonded network not working on Packet.net
Date: Tue, 26 Nov 2019 21:24:33 +0000
Message-ID: <69360.c558823357@nixpkgs.nixlore.dev>
In-Reply-To: <69360@nixpkgs.nixlore.dev>
References: <69360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69360#issuecomment-558823357
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd v242 assigns MAC addresses to bonds based on the hash of the interface name and the machine ID. [Before, the bond0 MAC was the MAC of the lowest interface.
](https://www.reddit.com/r/networking/comments/4w9kig/is_there_a_standard_for_lacp_bond_mac_address/d657h22/) (also: https://www.cisco.com/c/en/us/support/docs/smb/switches/cisco-small-business-500-series-stackable-managed-switches/smb3088-link-aggregation-control-protocol-lacp-configuration-on-sx50.html).
So, the Packet machine would have the following metadata describing bond0:
```
    "interfaces": [
      {
        "name": "eth0",
        "mac": "50:6b:4b:44:00:ea",
        "bond": "bond0"
      },
      {
        "name": "eth1",
        "mac": "50:6b:4b:44:00:eb",
        "bond": "bond0"
      }
    ],
```
and then it'd come up with its own MACs out of thin air:
```
[root@c2-medium-provtest:~]# ip link
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN mode DEFAULT group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
2: enp5s0f0: <BROADCAST,MULTICAST,SLAVE,UP,LOWER_UP> mtu 1500 qdisc mq master bond0 state UP mode DEFAULT group default qlen 1000
    link/ether 06:eb:e5:f0:53:2d brd ff:ff:ff:ff:ff:ff
3: enp5s0f1: <BROADCAST,MULTICAST,SLAVE,UP,LOWER_UP> mtu 1500 qdisc mq master bond0 state UP mode DEFAULT group default qlen 1000
    link/ether 06:eb:e5:f0:53:2d brd ff:ff:ff:ff:ff:ff
4: bond0: <BROADCAST,MULTICAST,MASTER,UP,LOWER_UP> mtu 1500 qdisc noqueue state UP mode DEFAULT group default qlen 1000
    link/ether 06:eb:e5:f0:53:2d brd ff:ff:ff:ff:ff:ff
```
note it is now using the MAC `06:eb:e5:60:53:2d`.

We think this would confuse the upstream switch, until the LACP timeout occurred 30 minutes later. I haven't confirmed this with Packet.

Manually taking the lower MAC (`50:6b:4b:44:00:ea`) we can add this to the configuration.nix:
```
networking.interfaces.bond0.macAddress = "50:6b:4b:44:00:ea";
```
and the MAC will stay consistent and networking will work immediately.

The reason we were the first ones to find this and it took so long to debug is no other OS available on Packet offers systemd v242. Now that Ubuntu 19.10 will, Packet will have saved a lot of hours debugging this :)

A huge thank-you to @srhb, @andir, @mmlb, @arianvp, @johnalotoski, @disassembler, and certainly others through this nightmare.
