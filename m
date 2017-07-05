From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What wrong with snat (nftables)?
Date: Wed, 05 Jul 2017 06:55:18 +0000
Message-ID: <27093.c313017681@nixpkgs.nixlore.dev>
In-Reply-To: <27093@nixpkgs.nixlore.dev>
References: <27093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27093#issuecomment-313017681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not yet tested yet tested your example, but I use source nat for ipv6 with nftables on nixos:

```
table ip6 nat {
        chain postrouting {
                type nat hook postrouting priority 0; policy accept;
                oifname "vpn0" snat to fdda:d0d0:cafe:1300::1007
        }
}
```

My kernel version is `4.9.27` at the moment on this machine.
