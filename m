From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq doesn't answer DHCP requests
Date: Tue, 04 Aug 2015 14:05:12 +0000
Message-ID: <8967.c127623577@nixpkgs.nixlore.dev>
In-Reply-To: <8967@nixpkgs.nixlore.dev>
References: <8967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8967#issuecomment-127623577
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using isc-dhcp-server (attribute name `dhcp` ) instead, it just works. I have only tested this on a bridge with LXC containers. The dhcp requests show up in tcpdump when dumping the traffic of the bridge from the host but never make it to dnsmasq (checked with strace), even though it is listening on port 67 UDP.

Using a dedicated LXC container with Ubuntu trusty that just does DHCP with dnsmasq on the same bridge, it works, so it has to be related to NixOS. Disabling the firewall doesn't help.
