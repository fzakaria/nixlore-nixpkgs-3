From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS/NixOps best practices for small lab?
Date: Mon, 03 Aug 2015 21:26:20 +0000
Message-ID: <9099.c127410056@nixpkgs.nixlore.dev>
In-Reply-To: <9099@nixpkgs.nixlore.dev>
References: <9099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9099#issuecomment-127410056
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. NixOS version is not being tracked by Git. Rather it is
>    determined by running nix-channel commands on the hosts.
>    This means that from a network-wide perspective each machine
>    is being managed imperatively rather than declaratively from
>    the Git repository. How should I solve this? (Is NixOps the
>    solution?)
> 2. The current state of the machine with respect to the Git
>    repository is not clear. How do I know what is really
>    running? One idea I have is to give each machine its own
>    branch and have it always push its current running
>    configuration there. This would then be manually reconciled
>    with the master branch when machines should be brought
>    closer into sync. This may be insanely over-complicated. The
>    problem I want to avoid is losing changes when reinstalling
>    a server from the master Git repo.
> 
> Generally I suppose that what I want to know is how other people
> would approach these problem and where I could find example
> configurations for reference. Also: is this a use case for
> NixOps or not? I am not sure because the collection of servers I
> am running is static and I am not dynamically provisioning new
> ones.

You could use NixOps.  Then the machines whould be built on the central
configuration machine (which has the NixOps sqlite database) with the
same NixOS version and the closure copied and deployed on the target
machine.

I haven't found a way to specify a different NixOS channel per machine
(e.g. something on stable and something on unstable).  It might be
possible to have NixOS channel per NixOps network, but that doesn't seem
so convenient.

You don't have to use the standard NixOS channel but instead manage your
own.  Or you can specify your own nixpkgs repo instead.  The more your
nixpkgs differ from the official hydra, the more compilation you'll have
to do.

But you don't have to use NixOps.  It might be easier to simply manage
the machines via ssh.

And if you want complete control over the packages, fork nixpkgs and use
your fork for the machines directly, instead of nix-channel.
