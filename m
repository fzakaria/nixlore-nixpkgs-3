From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Fri, 07 Jul 2017 00:42:13 +0000
Message-ID: <27093.c313556630@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313556630
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why this happens.
I only know that it requires `conntrack` to reverse SNAT:

```
$ lsmod | grep conntrack                                                                                                                                             
nf_conntrack_netlink    32768  0                                                                                                                                                              
nf_conntrack_ipv4      16384  3                                                                                                                                                               
nf_defrag_ipv4         16384  1 nf_conntrack_ipv4                                                                                                                                             
nf_conntrack_ipv6      20480  3                                                                                                                                                               
nf_defrag_ipv6         36864  1 nf_conntrack_ipv6                                                                                                                                             
nf_conntrack           86016  8 nft_ct,nf_conntrack_ipv6,nf_conntrack_ipv4,nf_conntrack_netlink,nf_nat_ipv6,nf_nat_masquerade_ipv4,nf_nat_ipv4,nf_nat                                         
nfnetlink              16384  3 nfnetlink_log,nf_conntrack_netlink,nf_tables                                                                                                                  
ipv6                  389120  1475 esp6,nf_conntrack_ipv6,nf_reject_ipv6,ip6_gre,nf_defrag_ipv6,wireguard,nf_nat_ipv6,ip6_tunnel,bridge 
```

tracked connection can be also listed with `conntrack -L` from `conntrack_tools`. Apart from that the only two workarounds comes to my mind are: 
- Use public ipv6 addresses and do routing
- Try to dnat the reverse path (and make it stateless this way).
