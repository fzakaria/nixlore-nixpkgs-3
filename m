From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen-bridge sets incorrect netmask when using non default values for bridge adress/netmask
Date: Sun, 09 Apr 2017 08:24:34 +0000
Message-ID: <24588.c292771991@nixpkgs.nixlore.dev>
In-Reply-To: <24588@nixpkgs.nixlore.dev>
References: <24588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24588#issuecomment-292771991
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plan to eventually split dom0 module into two:

* most of the current dom0,
* "normal networking setup profile",

But, currently, I just comment out the networking part of dom0 module
and configure things by hand, unfortunately :(

Your best bet, AFAICS, is, too, to comment out networking setup in dom0,
check that your VMs boot, and then reimplement networking you want using
other modules (define bridges as `networking.bridges`, run your own
`dnsmasq` and so on).

Clearly, not enough people are using Xen on NixOS to make something
generic. I don't have spare time for NixOS Xen ATM, but I hope to get
some later. So, please, share your results in meantime.

(/me sends rays of Xen-love your way)
