From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Fri, 27 Mar 2026 01:33:01 +0000
Message-ID: <72580.c4139437607@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-4139437607
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed it by adding this nftables rule:
```
table ip nat {
  chain postrouting {
    type nat hook postrouting priority 100; policy accept;
    # NAT traffic from container to external network
    ip saddr 172.12.0.0/24 oifname "lan" masquerade
  }
}
```

This assumes all containers are on the `172.12.0.0/24` subnet, like so (I put the host on a different subnet and set the subnet of the internal network to `/23`):
```
hostAddress = "172.12.1.${builtins.toString (20 + id)}";
localAddress = "172.12.0.${builtins.toString (20 + id)}";
```
