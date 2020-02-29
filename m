From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iptables: switch from iptables-legacy to iptables-nftables-compat
Date: Sat, 29 Feb 2020 09:49:58 +0000
Message-ID: <81172.c592927273@nixpkgs.nixlore.dev>
In-Reply-To: <81172@nixpkgs.nixlore.dev>
References: <81172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81172#issuecomment-592927273
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nft list ruleset` should work properly now:
```bash
% nft list ruleset
table ip filter {
	chain INPUT {
		type filter hook input priority filter; policy accept;
		meta l4proto tcp ip saddr X.X.X.X tcp dport 6600 counter packets 0 bytes 0 accept
		meta l4proto tcp ip saddr X.X.X.X tcp dport 6600 counter packets 947 bytes 72714 accept
		meta l4proto tcp ip saddr X.X.X.X tcp dport 22 counter packets 0 bytes 0 accept
		meta l4proto tcp ip saddr X.X.X.X tcp dport 22 counter packets 0 bytes 0 accept
		counter packets 105754692 bytes 7736336680 jump nixos-fw
	}

	chain FORWARD {
		type filter hook forward priority filter; policy accept;
		counter packets 635548 bytes 558895063 jump DOCKER-USER
		counter packets 635548 bytes 558895063 jump DOCKER-ISOLATION-STAGE-1
		oifname "docker0" ct state related,established counter packets 237579 bytes 345586224 accept
		oifname "docker0" counter packets 0 bytes 0 jump DOCKER
		iifname "docker0" oifname != "docker0" counter packets 153745 bytes 21586807 accept
		iifname "docker0" oifname "docker0" counter packets 0 bytes 0 accept
	}

	chain OUTPUT {
		type filter hook output priority filter; policy accept;
	}

	chain nixos-fw-accept {
		counter packets 105587858 bytes 7722170131 accept
	}

	chain nixos-fw-refuse {
		meta l4proto tcp tcp flags & (fin|syn|rst|ack) != syn counter packets 19533 bytes 1354709 reject with tcp reset
		counter packets 147301 bytes 12811840 reject
	}

	chain nixos-fw-log-refuse {
		pkttype != unicast counter packets 53770 bytes 7484137 jump nixos-fw-refuse
		counter packets 113064 bytes 6682412 jump nixos-fw-refuse
	}

	chain nixos-fw {
		iifname "docker0" counter packets 739 bytes 47466 jump nixos-fw-accept
		iifname "docker0" counter packets 0 bytes 0 jump nixos-fw-accept
		iifname "ztuze5qw7u" counter packets 1811581 bytes 95121262 jump nixos-fw-accept
		iifname "wg0" counter packets 0 bytes 0 jump nixos-fw-accept
		iifname "lo" counter packets 326853 bytes 51586185 jump nixos-fw-accept
		ct state related,established counter packets 102619721 bytes 7501147392 jump nixos-fw-accept
		meta l4proto tcp tcp dport 25565 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto tcp tcp dport 37031 counter packets 231280 bytes 12622792 jump nixos-fw-accept
		meta l4proto udp udp dport 9993 counter packets 2202 bytes 130465 jump nixos-fw-accept
		meta l4proto udp udp dport 25565 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto udp udp dport 37031 counter packets 594480 bytes 61452711 jump nixos-fw-accept
		meta l4proto udp udp dport 51820 counter packets 5 bytes 1044 jump nixos-fw-accept
		meta l4proto icmp icmp type echo-request counter packets 997 bytes 60814 jump nixos-fw-accept
		counter packets 166834 bytes 14166549 jump nixos-fw-log-refuse
	}

	chain DOCKER {
	}

	chain DOCKER-ISOLATION-STAGE-1 {
		iifname "docker0" oifname != "docker0" counter packets 153745 bytes 21586807 jump DOCKER-ISOLATION-STAGE-2
		counter packets 635548 bytes 558895063 return
	}

	chain DOCKER-ISOLATION-STAGE-2 {
		oifname "docker0" counter packets 0 bytes 0 drop
		counter packets 153745 bytes 21586807 return
	}

	chain DOCKER-USER {
		counter packets 635548 bytes 558895063 return
	}
}
table ip6 filter {
	chain INPUT {
		type filter hook input priority filter; policy accept;
		counter packets 3938252 bytes 823985400 jump nixos-fw
	}

	chain FORWARD {
		type filter hook forward priority filter; policy accept;
	}

	chain OUTPUT {
		type filter hook output priority filter; policy accept;
	}

	chain nixos-fw-accept {
		counter packets 3938239 bytes 823984620 accept
	}

	chain nixos-fw-refuse {
		meta l4proto tcp tcp flags & (fin|syn|rst|ack) != syn counter packets 13 bytes 780 reject with tcp reset
		counter packets 0 bytes 0 reject
	}

	chain nixos-fw-log-refuse {
		pkttype != unicast counter packets 0 bytes 0 jump nixos-fw-refuse
		counter packets 13 bytes 780 jump nixos-fw-refuse
	}

	chain nixos-fw {
		iifname "docker0" counter packets 0 bytes 0 jump nixos-fw-accept
		iifname "docker0" counter packets 0 bytes 0 jump nixos-fw-accept
		iifname "ztuze5qw7u" counter packets 1548445 bytes 111985631 jump nixos-fw-accept
		iifname "wg0" counter packets 0 bytes 0 jump nixos-fw-accept
		iifname "lo" counter packets 120 bytes 8456 jump nixos-fw-accept
		ct state related,established counter packets 2389674 bytes 711990533 jump nixos-fw-accept
		meta l4proto tcp tcp dport 25565 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto tcp tcp dport 37031 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto udp udp dport 9993 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto udp udp dport 25565 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto udp udp dport 37031 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto udp udp dport 51820 counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto ipv6-icmp icmpv6 type nd-redirect counter packets 0 bytes 0 drop
		meta l4proto ipv6-icmp icmpv6 type  counter packets 0 bytes 0 drop
		meta l4proto ipv6-icmp counter packets 0 bytes 0 jump nixos-fw-accept
		meta l4proto udp ip6 daddr fe80::/64 udp dport 546 counter packets 0 bytes 0 jump nixos-fw-accept
		counter packets 13 bytes 780 jump nixos-fw-log-refuse
	}
}
table ip raw {
	chain PREROUTING {
		type filter hook prerouting priority raw; policy accept;
		counter packets 106472347 bytes 8304773729 jump nixos-fw-rpfilter
	}

	chain OUTPUT {
		type filter hook output priority raw; policy accept;
	}

	chain nixos-fw-rpfilter {
		fib saddr . mark . iif oif != 0 counter packets 106460273 bytes 8303018760 return
		meta l4proto udp udp sport 67 udp dport 68 counter packets 0 bytes 0 return
		meta l4proto udp ip saddr 0.0.0.0 ip daddr 255.255.255.255 udp sport 68 udp dport 67 counter packets 0 bytes 0 return
		counter packets 12074 bytes 1754969 drop
	}
}
table ip6 raw {
	chain PREROUTING {
		type filter hook prerouting priority raw; policy accept;
		counter packets 3938252 bytes 823985400 jump nixos-fw-rpfilter
	}

	chain OUTPUT {
		type filter hook output priority raw; policy accept;
	}

	chain nixos-fw-rpfilter {
		fib saddr . mark . iif oif != 0 counter packets 3938252 bytes 823985400 return
		counter packets 0 bytes 0 drop
	}
}
table ip nat {
	chain PREROUTING {
		type nat hook prerouting priority dstnat; policy accept;
		counter packets 919831 bytes 86687828 jump nixos-nat-pre
		fib daddr type local counter packets 794253 bytes 71267200 jump DOCKER
	}

	chain INPUT {
		type nat hook input priority 100; policy accept;
	}

	chain POSTROUTING {
		type nat hook postrouting priority srcnat; policy accept;
		oifname != "docker0" ip saddr 172.17.0.0/16 counter packets 6475 bytes 375721 masquerade
		counter packets 738425 bytes 69618796 jump nixos-nat-post
	}

	chain OUTPUT {
		type nat hook output priority -100; policy accept;
		counter packets 742600 bytes 69808184 jump nixos-nat-out
		ip daddr != 127.0.0.0/8 fib daddr type local counter packets 22087 bytes 1262082 jump DOCKER
	}

	chain nixos-nat-pre {
		iifname "wg0" counter packets 1235 bytes 116346 meta mark set 0x1
	}

	chain nixos-nat-post {
		mark 0x1 counter packets 1235 bytes 116346 masquerade
		ip saddr 10.100.0.0/24 counter packets 33514 bytes 3395481 masquerade
	}

	chain nixos-nat-out {
	}

	chain DOCKER {
		iifname "docker0" counter packets 47 bytes 2820 return
	}
}
table ip6 nat {
	chain PREROUTING {
		type nat hook prerouting priority dstnat; policy accept;
		counter packets 1243 bytes 99416 jump nixos-nat-pre
	}

	chain INPUT {
		type nat hook input priority 100; policy accept;
	}

	chain POSTROUTING {
		type nat hook postrouting priority srcnat; policy accept;
		counter packets 65152 bytes 5212120 jump nixos-nat-post
	}

	chain OUTPUT {
		type nat hook output priority -100; policy accept;
		counter packets 65152 bytes 5212120 jump nixos-nat-out
	}

	chain nixos-nat-pre {
	}

	chain nixos-nat-post {
	}

	chain nixos-nat-out {
	}
}
```
