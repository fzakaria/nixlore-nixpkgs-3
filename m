From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Fri, 19 Sep 2014 05:14:42 +0000
Message-ID: <4155.c56136059@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-56136059
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Iptables-restore trashes any stateful rules that were added. Running
containers adds rules, for example.

Wout.
On Sep 19, 2014 1:04 AM, "lethalman" notifications@github.com wrote:

> I think there should be a common services.iptables configuration, used by
> firewall, nat and others. Then iptables-restore shall be done in
> services.iptables once for the unified rules.
> 
> On Fri, Sep 19, 2014 at 1:02 AM, Alexei Robyn notifications@github.com
> wrote:
> 
> > I have a working iptables-restore based firewall.nix/nat.nix that I've
> > been playing with/testing for a few weeks, could clean it up in the next
> > few days and push it to github if you like.
> > 
> > I spoke to @edolstra https://github.com/edolstra about the idea
> > previously and he mentioned there would be issues with packages that
> > add/change iptables rules (e.g. libvirtd) getting their rules trashed by
> > iptables-restore, currently my implementation just ignores this issue.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-56115638.
> 
> ## 
> 
> www.debian.org - The Universal Operating System
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-56115792.
