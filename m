From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf.conf: Remove forced NSCD service restart
Date: Sun, 23 Sep 2018 19:37:27 +0000
Message-ID: <42569.c423842041@nixpkgs.nixlore.dev>
In-Reply-To: <42569@nixpkgs.nixlore.dev>
References: <42569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42569#issuecomment-423842041
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does vpnc modify the DNS configuration? Is it aware of resolvconf.conf, does employ systemd-resolvd's services?

nscd's internal reload triggers at the file modification of `/etc/resolv.conf`. Maybe vpnc uses some other means that does not trigger this modification. Maybe there is a bug in nscd and it does not see the modification of the target if `/etc/resolv.conf` is a symbolic link.

I believe, nscd can be configured to watch for other files as well, but treat this as hearsay.

So, multiple routes from here to go.
