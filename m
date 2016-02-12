From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Fri, 12 Feb 2016 17:36:26 +0000
Message-ID: <12957.c183423683@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-183423683
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The netfilter modules had vulnerabilities [in the past](https://www.cvedetails.com/vulnerability-list/vendor_id-959/product_id-1656/Netfilter-Core-Team-Iptables.html), but that's not the point, because _every_ piece of software has its bugs, but _adding_ more stuff instead of _removing_ stuff is the same way as AV vendors are approaching this, by blacklisting stuff that's known to be bad instead of whitelisting stuff that's known to be good.

As for the netfilter, the "dozens" of ad-hoc services are only relevant for desktop systems if users aren't careful enough to disable them in the first place, on dedicated servers however there shouldn't run any "ad-hoc services" which you don't explicitly enable in your NixOS config.

And even if it comes to "ad-hoc services" in terms of nixpkgs, we should rather make listening to these ports optional than make it the default.

For example if you have an IM client and want to transfer files, you may actively _want_ to open ports and the only thing the netfilter is doing is making it even harder for you to actually do what you _want_ to do.
