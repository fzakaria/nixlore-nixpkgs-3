From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Sun, 04 Oct 2015 12:54:19 +0000
Message-ID: <10101.c145348409@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-145348409
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually affects running e.g. libvirt or lxc containers, as they start dnsmasq servers for DHCP on the container/VM. This probably is a more common use case where you don't actually handle the DHCP server yourself and it is not intuitive to check this firewall setting in this case. (Multiple people asking on IRC in recent times)
