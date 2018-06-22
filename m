From: "jemilsson" <jemilsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.vlans fails to bring up interfaces at boot (RTNETLINK answers: Network is down)
Date: Fri, 22 Jun 2018 07:06:42 +0000
Message-ID: <28620.c399343510@nixpkgs.nixlore.dev>
In-Reply-To: <28620@nixpkgs.nixlore.dev>
References: <28620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28620#issuecomment-399343510
X-GitHub-Login: jemilsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still experiencing this issue. I have a fairly complex networking setup with several vlan interfaces attached to a single physical interface. More often than not the system fails to bring up some of the vlan interfaces. It seems as if it tries to bring up the vlan interface before the physical interface is completely up and running.

This is what it often looks like in the journal:

```
Jun 22 08:23:22 brody systemd[1]: Found device Ethernet Connection I354.
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface vlan1001...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface lan-1...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface vlan1005...
Jun 22 08:23:22 brody systemd[1]: Starting Address configuration of enp0s20f0...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface vlan1000...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface vlan1004...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface management...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface wan...
Jun 22 08:23:22 brody systemd[1]: Starting Link configuration of enp0s20f0...
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface vlan1002...
Jun 22 08:23:22 brody kernel: 8021q: 802.1Q VLAN Support v1.8
Jun 22 08:23:22 brody network-link-enp0s20f0-start[669]: Configuring link...
Jun 22 08:23:22 brody lan-1-netdev-start[643]: RTNETLINK answers: Network is down
Jun 22 08:23:22 brody systemd[1]: Starting Vlan Interface vlan1006...
Jun 22 08:23:22 brody vlan1001-netdev-start[642]: RTNETLINK answers: Network is down
Jun 22 08:23:22 brody systemd[1]: vlan1001-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Jun 22 08:23:22 brody systemd[1]: lan-1-netdev.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Jun 22 08:23:22 brody systemd[1]: Started Address configuration of enp0s20f0.
Jun 22 08:23:22 brody systemd[1]: Found device /sys/subsystem/net/devices/vlan1001.
Jun 22 08:23:22 brody systemd[1]: Starting Link configuration of vlan1001...
Jun 22 08:23:22 brody systemd[1]: Found device /sys/subsystem/net/devices/lan-1.
Jun 22 08:23:22 brody network-link-vlan1001-start[703]: Configuring link...
Jun 22 08:23:22 brody systemd[1]: Starting Link configuration of lan-1...
Jun 22 08:23:22 brody network-link-lan-1-start[705]: Configuring link...
Jun 22 08:23:22 brody kernel: IPv6: ADDRCONF(NETDEV_UP): enp0s20f0: link is not ready
Jun 22 08:23:22 brody kernel: 8021q: adding VLAN 0 to HW filter on device enp0s20f0
Jun 22 08:23:22 brody kernel: IPv6: ADDRCONF(NETDEV_UP): lan-1: link is not ready
Jun 22 08:23:22 brody kernel: IPv6: ADDRCONF(NETDEV_UP): vlan1001: link is not ready
Jun 22 08:23:22 brody network-link-enp0s20f0-start[669]: bringing up interface... done
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): vlan1005: link is not ready
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): management: link is not ready
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): vlan1004: link is not ready
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): vlan1000: link is not ready
Jun 22 08:23:23 brody network-link-lan-1-start[705]: bringing up interface... done
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): wan: link is not ready
Jun 22 08:23:23 brody systemd[1]: Started Vlan Interface vlan1005.
Jun 22 08:23:23 brody systemd[1]: Started Vlan Interface vlan1000.
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): vlan1002: link is not ready
Jun 22 08:23:23 brody systemd[1]: Started Vlan Interface vlan1004.
Jun 22 08:23:23 brody kernel: IPv6: ADDRCONF(NETDEV_UP): vlan1006: link is not ready
Jun 22 08:23:23 brody systemd[1]: Started Vlan Interface management.
Jun 22 08:23:23 brody network-link-vlan1001-start[703]: bringing up interface... Cannot find device "vlan1001"
Jun 22 08:23:23 brody network-link-vlan1001-start[703]: failed
```

The complete nixos configuration for a system with this issue can be found here: https://github.com/jemilsson/nixos-configuration/blob/master/machines/brody/configuration.nix.

I am running NixOS 18.03.132748.68e02f8ff21 (Impala) on a physical machine. 

I would be happy to assist in troubleshooting this issue.
