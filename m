From: "vselin" <vselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Sun, 27 Sep 2015 20:07:25 +0000
Message-ID: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101
X-GitHub-Login: vselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a first step of requesting IP address from DHCP server host sends `DHCP Discover` packet on UDP 67. Source address in this request is 0.0.0.0.
If host with DHCP server is using NixOS and has `networking.firewall.enable = true` and `networking.firewall.checkReversePath = true` than netfilter rule in `raw` table

```
iptables -t raw -A PREROUTING -m rpfilter --invert -j DROP
```

drops packets with source address 0.0.0.0 silently.
Consequently DHCP session fails.

https://github.com/NixOS/nixpkgs/blob/release-15.09/nixos/modules/services/networking/firewall.nix#L103-L107

Setting `networking.firewall.allowedUDPPorts` or `networking.firewall.trustedInterfaces` has no effect on situation.

Also noteworthy is that setting sysctl `net.ipv4.conf.default.rp_filter = 1` does not prevent DHCP to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10101
