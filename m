From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 16 Dec 2014 17:14:47 +0000
Message-ID: <5246.c67195166@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67195166
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Systemd assumes to much and at the same time limits portability on anything but systemd. Docker has to deal with data volumes(where services store their data) and ports exposion betwene services, so let's think out of the systemd box(because it's really just a very limited box).

I was really just looking for a list of all things a supervisor could handle, looks like indeed systemd doesn't directly support those two use cases but neither does Docker really... either way glue code is needed no?

> > Multiple instances of the same service can exist, as long as they don't have conflicting resource use, e.g. socket binds, single-writer paths.
> 
> That's not something sal will deal with, sal is only about definitions. I think it's not too hard to add multy service support.

Hmmm... so you'd give the SAL functions a `config` with overridden `config.service.x` for each instance of a service? That might work...

> > The SAL does NOT do:
> > service supervision
> > logging stdout/stdenv
> > userids, permissions, limits, timers, devices, mount points...
> > These are the domain of the service supervisor, e.g. systemd for NixOS, supervisord, or even simply a user running things manually.
> 
> It does not, but it knows what features are supported by process manager.

I was afraid that would cause supervisor-specific code into the services. It would be nice to write a service definition and have it work on new supervisors without change. Unfounded fear?

> > These options could be abstracted as follows: ...
> 
> That's up to process manager implementation that will be using sal. In docker, clearly services will not be abstracted like this. Still thanks for idea for later implementation.

Yeah I was focusing too much on an abstracted interface at the filesystem level, but indeed that's not necessary because we control the supervisor as well as the service. So all you need is the service information and then the supervisor can implement it somehow.

> I have to add things i'm working on:
> - storage abstraction (with access control lists)
> - sockets support
> - process privileges and process pre/post phases privileges

Please push changes :grin:.

So, how do you envision the workflow for a user that wants to run nginx as himself for development, or e.g. a CMS deployment via nixpkgs on an Ubuntu server?
