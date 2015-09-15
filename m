From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Tue, 15 Sep 2015 18:36:20 +0000
Message-ID: <4155.c140493249@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140493249
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm worried about is how this will interact with
networking.firewall.extraCommands which expect the state of the firewall to
be flushed prior to being executed and therefore cannot be saved. Given
that this conflicts with the idea of parsing running rules to be saved, I
don't think you can come up with a strategy here that doesn't break
something. It would be better to create an entirely new interface with no
surprises and have users migrate.

On Tue, Sep 15, 2015, 11:09 lethalman notifications@github.com wrote:

> Let's try to shrink the problem at least.
> 
> To address the external iptables rule I guess we need some intelligence in
> parsing iptables-save, in order to readd them in an eventual
> iptables-restore. Is that the only approach possible?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140486482.
