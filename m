From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Sun, 09 Jul 2017 15:16:24 +0000
Message-ID: <27093.c313925965@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313925965
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the netfilter related modules on my system:

```
$ lsmod | grep nf_
nf_conntrack_netlink    32768  0                                                                                                                                            
nf_reject_ipv4         16384  1 nft_reject_inet                                                                                                                             
nf_reject_ipv6         16384  1 nft_reject_inet                                                                                                                             
nf_nat_masquerade_ipv4    16384  1 nft_masq_ipv4                                                                                                                            
nf_conntrack_ipv4      16384  3                                                                                                                                             
nf_defrag_ipv4         16384  1 nf_conntrack_ipv4                                                                                                                           
nf_nat_ipv4            16384  1 nft_chain_nat_ipv4                                                                                                                          
nf_conntrack_ipv6      20480  3                                                                                                                                             
nf_defrag_ipv6         36864  1 nf_conntrack_ipv6                                                                                                                           
nf_nat_ipv6            16384  1 nft_chain_nat_ipv6                                                                                                                          
nf_nat                 24576  4 nft_nat,nf_nat_ipv6,nf_nat_masquerade_ipv4,nf_nat_ipv4                                                                                      
nf_conntrack           86016  8 nft_ct,nf_conntrack_ipv6,nf_conntrack_ipv4,nf_conntrack_netlink,nf_nat_ipv6,nf_nat_masquerade_ipv4,nf_nat_ipv4,nf_nat                       
nf_tables_inet         16384  4                                                                                                                                             
nf_tables_ipv6         16384  3 nf_tables_inet                                                                                                                              
nf_tables_ipv4         16384  3 nf_tables_inet                                                                                                                              
nf_tables              69632  2707 nft_ct,nft_nat,nft_chain_nat_ipv6,nft_chain_nat_ipv4,nft_reject,nft_set_hash,nf_tables_ipv6,nf_tables_ipv4,nft_masq,nft_reject_inet,nft_meta,nft_set_rbtree,nft_masq_ipv4,nft_counter,nft_log,nf_tables_inet                                                                                                          
nfnetlink              16384  3 nfnetlink_log,nf_conntrack_netlink,nf_tables                                                                                                
ipv6                  389120  1497 esp6,nf_conntrack_ipv6,nf_reject_ipv6,ip6_gre,nf_defrag_ipv6,wireguard,nf_nat_ipv6,ip6_tunnel,bridge  
```

nf_conntrack might be important for your use case.
