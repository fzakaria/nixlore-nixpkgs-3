From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not work nftable on linux kernel 4.17
Date: Wed, 22 Aug 2018 21:15:57 +0000
Message-ID: <45483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45483
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Not work nftable on linux kernel 4.17

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.18, NixOS, 18.09pre150208.05310e3172f (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre149415.8395f9aa85e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
nft rules:
```
table inet raw {
  chain checks-flags {
    tcp flags & (fin|syn) == (fin|syn) counter drop
    tcp flags & (syn|rst) == (syn|rst) counter drop
    tcp flags & (fin|syn|rst|psh|ack|urg) < (fin) counter drop
    tcp flags & (fin|syn|rst|psh|ack|urg) == (fin|psh|urg) counter drop
  }
  chain prerouting {
    type filter hook prerouting priority -300; policy accept;
    jump checks-flags
    iif "lo" counter notrack
  }
  chain output {
    type filter hook output priority -300; policy accept;
    oif "lo" counter notrack
  }
}

table inet filter {
  chain checks-base {
    ct state invalid drop
    ct state {established, related} accept
  }
  chain input {
    type filter hook input priority 0; policy drop;
    jump checks-base
    iif "lo" notrack accept
    ip protocol icmp icmp type { echo-request} ct state new accept
    tcp dport { 22 } ct state new accept
    tcp dport { 80 } ct state new accept
    tcp dport { 443 } ct state new accept
  }
  chain output {
    type filter hook output priority 0; policy accept;
    jump checks-base
    oif "lo" notrack accept
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
    jump checks-base
    ip protocol icmp icmp type { echo-request} ct state new accept
  }
}

```
systemctl status nftables
```
● nftables.service - nftables firewall
   Loaded: loaded (/nix/store/ij2gxzpq7hzy28mpc7rb4wkgp65vqmah-unit-nftables.service/nftables.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Wed 2018-08-22 23:40:20 MSK; 26min ago
  Process: 8301 ExecStart=/nix/store/0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check (code=exited, status=1/FAILURE)
 Main PID: 8301 (code=exited, status=1/FAILURE)

авг 22 23:40:20 test-vm systemd[1]: ^[[0;1;39m^[[0;1;39mnftables.service: Main process exited, code=exited, status=1/FAILURE
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]: /nix/store/8libk4dnqczkgzckzpd6bf94y9gdl0na-nftables-rules:40:5-20: Error: Could not process rule: No such file or directory
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]:     jump checks-base
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]:     ^^^^^^^^^^^^^^^^
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]: In file included from /nix/store/zfs31qndry34ank54ari3gdj41xrznpd-nftables-rules:3:1-69:
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]: /nix/store/8libk4dnqczkgzckzpd6bf94y9gdl0na-nftables-rules:41:5-66: Error: Could not process rule: No such file or directory
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]:     ip protocol icmp icmp type { echo-request} ct state new accept
авг 22 23:40:20 test-vm 0dr2yqkrv7v87lmvyx7b2nvchmdmvl4k-nftables-check[8301]:     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
авг 22 23:40:20 test-vm systemd[1]: ^[[0;1;39m^[[0;1;39mnftables.service: Failed with result 'exit-code'.
авг 22 23:40:20 test-vm systemd[1]: ^[[0;1;39mFailed to start nftables firewall.
```
zcat /proc/config.gz | grep NF_TABLES
```
CONFIG_NF_TABLES=m
# CONFIG_NF_TABLES_INET is not set
# CONFIG_NF_TABLES_NETDEV is not set
# CONFIG_NF_TABLES_IPV4 is not set
# CONFIG_NF_TABLES_ARP is not set
# CONFIG_NF_TABLES_IPV6 is not set
# CONFIG_NF_TABLES_BRIDGE is not set
```
lsmod | grep '^nf'
```
nf_conntrack_ftp       20480  0
nf_conntrack_ipv6      16384  0
nf_defrag_ipv6         20480  1 nf_conntrack_ipv6
nf_conntrack_ipv4      16384  0
nf_defrag_ipv4         16384  1 nf_conntrack_ipv4
nft_ct                 16384  0
nf_conntrack          118784  4 nf_conntrack_ipv6,nf_conntrack_ipv4,nft_ct,nf_conntrack_ftp
nft_set_bitmap         16384  0
nft_set_hash           28672  0
nft_set_rbtree         16384  0
nft_counter            16384  0
nft_meta               16384  0
nf_tables             106496  6 nft_ct,nft_set_rbtree,nft_set_bitmap,nft_counter,nft_meta,nft_set_hash
nfnetlink              16384  1 nf_tables

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45483
