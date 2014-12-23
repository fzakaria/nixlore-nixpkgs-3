From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 23 Dec 2014 16:49:31 +0000
Message-ID: <5246.c67972108@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67972108
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra sal is not ment as replacement for systemd, it's ment as
abstraction for services that can be abstracted. It's design is based on
deep tought not on local process managers, because that's easy, but based
on distributed process managers like mesos and kubernetes. I think that's
the future, or at least industry is going in that direction, take a look
docker and coreos Rocket for example. I would like for nix to ne
competative here.

I'm currently more focused on sal as on nixos systemd services and after i
will make implementation for local services and docker, i will start
porting all relevant services to sal.
On Dec 23, 2014 3:43 PM, "Michael Raskin" notifications@github.com wrote:

> > I'm not in favor of a service abstraction layer. We've already had one
> > (`jobs`) and it doesn't work very well, because you can't really prevent
> > the semantics of the underlying init system from leaking through. For
> > instance, the `jobs` attribute exposed Upstart's notion of dependencies
> > between services, which is very different from systemd's.
> 
> And the reason was that we didn't have two implementations to see the
> problems clearly from the very beginning.
> 
> > Worse, this will condemn us to using no more than the greatest common
> > denominator of init systems, which is pretty small. It means we won't be
> > able to use any of systemd's great features (e.g. socket activation,
> > startup notification, reliable stopping of services, sandboxing, etc.).
> 
> Actually, SAL is able to provide more information for the supervisors
> that want to use it.
> 
> > It also doesn't provide advantages on NixOS, since it only supports
> > systemd.
> 
> Which could be improved, too.
> 
> Also, just like we try to keep most packages in NixPkgs portable to
> non-NixOS, it can be a good idea to keep most simple services in NixOS
> portable to other supervisors.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67957240.
