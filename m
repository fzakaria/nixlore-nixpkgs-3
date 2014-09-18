From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/{firewall,nat}: Standardize around an iptables-restore / nftables solution
Date: Thu, 18 Sep 2014 23:04:02 +0000
Message-ID: <4155.c56115792@nixpkgs.nixlore.dev>
In-Reply-To: <4155@nixpkgs.nixlore.dev>
References: <4155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-56115792
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there should be a common services.iptables configuration, used by
firewall, nat and others. Then iptables-restore shall be done in
services.iptables once for the unified rules.

On Fri, Sep 19, 2014 at 1:02 AM, Alexei Robyn notifications@github.com
wrote:

> I have a working iptables-restore based firewall.nix/nat.nix that I've
> been playing with/testing for a few weeks, could clean it up in the next
> few days and push it to github if you like.
> 
> I spoke to @edolstra https://github.com/edolstra about the idea
> previously and he mentioned there would be issues with packages that
> add/change iptables rules (e.g. libvirtd) getting their rules trashed by
> iptables-restore, currently my implementation just ignores this issue.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/4155#issuecomment-56115638.

## 

www.debian.org - The Universal Operating System
