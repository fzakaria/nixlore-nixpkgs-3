From: "openalmeida" <openalmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: iif/oif startup problems
Date: Thu, 17 Sep 2020 20:39:42 +0000
Message-ID: <71227.c694487772@nixpkgs.nixlore.dev>
In-Reply-To: <71227@nixpkgs.nixlore.dev>
References: <71227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71227#issuecomment-694487772
X-GitHub-Login: openalmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, @mweinelt 

use `iff` instead of `oif` not works for all, please check a situation below about ingress hook, the device option is required but NIC may bootup after nftables.service.

```
# nft
table netdev filter {
    chain wan_input {
        type filter hook ingress device "a_slow_nic" priority filter; policy accept;
        # all *wan interface should refuse dport 67 to avoid dhcp leaks
        udp dport 67 drop comment "proof dhcp service leaks to wan"
    }
}
```

I've got an urgly method when I found
`After=sys-subsystem-net-devices-_a_show_nic.device` was useless
and
`After=...-online.service` will leak connection which nft as a firewall is used to reject/drop.

```
# call `systemctl edit nftables.service` and apply content of these
[Service]
ExecStartPre=/bin/bash -c 'while ! /usr/sbin/ip link show a_slow_nic 2>/dev/null 1>&2; do sleep 0.03; done'
Restart=on-failure
RestartSec=5
TimeoutStartSec=10
# Type= set to oneshot is not allowed
# cos of systemd oneshot unit is a blocked operation which may hang up forever
Type=simple
```
