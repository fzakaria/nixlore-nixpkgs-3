From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Tue, 15 Sep 2015 18:53:31 +0000
Message-ID: <4155.c140498686@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140498686
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's utterly terrible given the only way to configure a marginally
complex firewall with our current options is to use extraCommands. It would
make way more sense to drop all runtime supplied firewall rules before
breaking extraCommands, as users should not expect NixOS to preserve
stateful configuration which it already manages.

Again, this is why a new interface needs to be made. There is no reason why
we can't create options which have the ability to define complex nftables
or iptables-restore rules. This would then replace the current firewall
with something flexible that shouldn't need extraCommands.

On Tue, Sep 15, 2015, 11:42 Eelco Dolstra notifications@github.com wrote:

> Sacrificing extraCommands sounds acceptable if we get an atomically
> updated firewall in exchange.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-140494742.
