From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Mon, 14 Sep 2015 16:00:32 +0000
Message-ID: <9683.c140124749@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140124749
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desired configuration is that `/etc/resolv.conf` should point to `dnsmasq`, and then `dnsmasq` gets updated by `resolvconf`.

Currently, `resolvconf` updates `dnsmasq` _and_ `/etc/resolv.conf`. `libc=NO` should stop that.
`dnsmasq_restart=...` makes sure `dnsmasq` actually reloads the new DNS settings provided by `resolvconf`.

An example where it is not desirable to write new nameservers into `/etc/resolv.conf` with `resolvconf` directly are, for example, VPN connections into a private network. When `dnsmasq` is receiving the updates from `resolvconf`, then the added DNS server can be bound to the private domain to only be queried for the private domain of the VPN. All other DNS traffic is still forwarded normally through the local network. Unfortunately, a setup like that is not possible within `/etc/resolv.conf` directly.
