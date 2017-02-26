From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 26 Feb 2017 14:21:20 +0000
Message-ID: <18842.c282559119@nixpkgs.nixlore.dev>
In-Reply-To: <18842@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#issuecomment-282559119
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestion for the example:
```
          # Check out https://wiki.nftables.org/ for better documentation.

          # Table for both IPv4 and IPv6.
          table inet filter {
            # Block all IPv4/IPv6 input traffic except SSH.
            chain input {
              type filter hook input priority 0;

              # accept any localhost traffic
              iifname lo accept

              # accept traffic originated from us
              ct state {established, related} accept

              # accept neighbour discovery otherwise IPv6 connectivity breaks
              ip6 nexthdr icmpv6 icmpv6 type { nd-neighbor-solicit, echo-request, nd-router-advert, nd-neighbor-advert } accept

              # accept SSH connections (required for a server)
              tcp dport 22 accept
              
              # count and drop any other traffic
              counter drop
            }
            
            # Allow anything out.
            chain output {
              type filter hook output priority 0;

              oifname lo accept

              accept
            }
            
            chain forward {
              type filter hook forward priority 0;

              accept
            }
          }
```

By far not a perfect example (I mainly copied the one from https://wiki.nftables.org/wiki-nftables/index.php/Simple_ruleset_for_a_workstation) but it should work (requires testing, unfortunately I can't do that ATM) but it should e.g. work with IPv6. But note that this can potentially still cause a lot of problems (it probably doesn't accept any ICMP packets -> outgoing ping, traceroute, etc. won't work).
