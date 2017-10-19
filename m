From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 19 Oct 2017 12:08:10 +0000
Message-ID: <30289.c337887710@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-337887710
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I see this:

```
Oct 19 08:05:06 nixus dockerd[1383]: time="2017-10-19T08:05:06-04:00" level=error msg="setting up rule failed, [-t nat -A PREROUTING -d 10.255.0.4 -p tcp --dport 15672 -j REDIRECT --to-port 15672]:  (iptables failed: iptables --wait -t nat -A PREROUTING -d 10.255.0.4 -p tcp --dport 15672 -j REDIRECT --to-port 15672: iptables: No chain/target/match by that name.
Oct 19 08:05:06 nixus dockerd[1383]:  (exit status 1))"
Oct 19 08:05:06 nixus dockerd[1383]: time="2017-10-19T08:05:06.557735348-04:00" level=error msg="Failed to add redirect rules for ep rabbit.1.y3zr2dotv7h5f7qyrjlixykt5 (42c37fb): reexec failed: exit status 6"
Oct 19 08:05:06 nixus dockerd[1383]: time="2017-10-19T08:05:06.632841070-04:00" level=warning msg="Running modprobe ip_vs failed with message: `modprobe: ERROR: could not insert 'ip_vs': Operation not permitted
Oct 19 08:05:06 nixus dockerd[1383]: insmod /run/current-system/kernel-modules/lib/modules/4.13.7-hardened/kernel/net/netfilter/ipvs/ip_vs.ko.xz`, error: exit status 1"
Oct 19 08:05:06 nixus dockerd[1383]: time="2017-10-19T08:05:06.634613982-04:00" level=error msg="Could not get ipvs family information from the kernel. It is possible that ipvs is not enabled in your kernel. Native loadbalancing will not work until this is fixed."
```

Adding `ip_vs` :)
