From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 8.0.6 -> 8.1.1
Date: Sat, 19 Oct 2019 19:56:07 +0000
Message-ID: <71365.c544192312@nixpkgs.nixlore.dev>
In-Reply-To: <71365@nixpkgs.nixlore.dev>
References: <71365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71365#issuecomment-544192312
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: DAD completed for 192.168.122.123
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: leased 192.168.122.123 for 3600 seconds
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: renew in 1800 seconds, rebind in 3150 seconds
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: writing lease `/var/db/dhcpcd/eth1.lease'
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: adding IP address 192.168.122.123/24 broadcast 192.168.122.255
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: adding route to 192.168.122.0/24
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: adding default route via 192.168.122.1
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: ARP announcing 192.168.122.123 (1 of 2), next in 2.0 seconds
окт 19 21:42:56 <HOST> dhcpcd[64435]: eth1: executing `/nix/store/494rdi0fi3mvvp1kz4a2kv58j6mwr73g-dhcpcd-8.1.1/libexec/dhcpcd-run-hooks' BOUND
окт 19 21:42:57 <HOST> dhcpcd[64435]: eth0: ARP announcing 192.168.248.201 (2 of 2)
окт 19 21:42:58 <HOST> dhcpcd[64435]: eth1: ARP announcing 192.168.122.123 (2 of 2)

окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: renewing lease of 192.168.248.201
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: sending REQUEST (xid 0x40199f83), next in 4.1 seconds
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: acknowledged 192.168.248.201 from 192.168.248.1
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: leased 192.168.248.201 for 3600 seconds
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: renew in 1800 seconds, rebind in 3150 seconds
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: writing lease `/var/db/dhcpcd/eth0.lease'
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: adding IP address 192.168.248.201/24 broadcast 192.168.248.255
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: ARP announcing 192.168.248.201 (1 of 2), next in 2.0 seconds
окт 19 22:12:55 <HOST> dhcpcd[64435]: eth0: executing `/nix/store/494rdi0fi3mvvp1kz4a2kv58j6mwr73g-dhcpcd-8.1.1/libexec/dhcpcd-run-hooks' RENEW
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: renewing lease of 192.168.122.123
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: sending REQUEST (xid 0x45d16c7), next in 3.9 seconds
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: acknowledged 192.168.122.123 from 192.168.122.1
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: leased 192.168.122.123 for 3600 seconds
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: renew in 1611 seconds, rebind in 2961 seconds
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: writing lease `/var/db/dhcpcd/eth1.lease'
окт 19 22:12:56 <HOST> dhcpcd[64435]: eth1: adding IP address 192.168.122.123/24 broadcast 192.168.122.255
```
after that there is nothing in the logs, and the server stops receiving the ip address
