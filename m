From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard: setup interface with systemd-networkd
Date: Mon, 27 Aug 2018 18:25:18 +0000
Message-ID: <45392.rc213068679@nixpkgs.nixlore.dev>
In-Reply-To: <45392.rc213018020@nixpkgs.nixlore.dev>
References: <45392@nixpkgs.nixlore.dev> <45392.rc213018020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45392#discussion_r213068679
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -201,43 +230,30 @@ let
>          };
>  
>          script = ''
> -          modprobe wireguard

When an unknown netlink type is requested the kernel tries to load the kernel module:


```console
╭─[~/git/nixpkgs]─[go-1_11]
╰─ % sudo rmmod wireguard
╭─[~/git/nixpkgs]─[go-1_11]
╰─ % lsmod | grep wireguard
╭─[~/git/nixpkgs]─[go-1_11]
╰─ % sudo ip l add dev foobar type wireguard
╭─[~/git/nixpkgs]─[go-1_11]
╰─ % lsmod | grep wireguard
wireguard             229376  0
ip6_udp_tunnel         16384  1 wireguard
udp_tunnel             16384  1 wireguard
ipv6                  503808  248 nf_conntrack_ipv6,bridge,ip6t_rpfilter,nf_defrag_ipv6,nf_nat_ipv6,wireguard
```
