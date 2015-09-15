From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Tue, 15 Sep 2015 07:40:08 +0000
Message-ID: <4155.c140308004@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140308004
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ipset only helps for ip address matches, not for generic iptables rules.
Unfortunately just using iptables-restore doesn't actually give you
atomicity in your rule chain as it just processes the clears / adds
internally. You would need to use a modern kernel with nftables to achieve
this effect. Unfortunately that is going to require users to port their
current config to a next generation nftables firewall. I think there is
something to be gained by having both implementations side by side and
phasing out the old one over the period of say a year.

On Mon, Sep 14, 2015 at 11:13 PM Roger Qiu notifications@github.com wrote:

> Currently, are changes made to firewall/nat applied atomically (to prevent
> packet drops)? (this could be done using iptables-restore).
> 
> To deal with external services also modifying iptables, there might be a
> way to merge the modifications together. Would the ipset utility help?
> http://ipset.netfilter.org/index.html
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140290913.
