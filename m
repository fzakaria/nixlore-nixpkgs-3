From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Mon, 14 Sep 2015 21:31:09 +0000
Message-ID: <9683.c140211175@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140211175
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that not more inline with the behavior you expect when using a dhcp
client. As far as I'm aware, if you prevent those from being set, then you
are breaking dhcp setting the default search domain as I don't think
dnsmasq adds it back in.

On Mon, Sep 14, 2015, 14:18 ts468 notifications@github.com wrote:

> @wkennington https://github.com/wkennington Thanks, I didn't know that
> dnsmasq uses inotify. But I've also got domain ... and search ... entries
> in /etc/resolv.conf that resolvconf is including for my VPN connections.
> What would be the disadvantage of setting libc=NO?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140208749.
