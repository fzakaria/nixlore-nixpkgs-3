From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 16 Dec 2014 14:54:56 +0000
Message-ID: <5246.c67170579@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67170579
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I started by reasoning that systemd is probably the most complete process supervisor and as such all other supervisors will implement subsets of what systemd does.

Systemd assumes  to much and at the same time limits portability on anything but systemd. Docker has to deal with data volumes(where services store their data) and ports exposion betwene services, so let's think out of the systemd box(because it's really just a very limited box).

> In the SAL we are interested in "user"-oriented services that communicate via sockets, D-BUS or the filesystem, either one-shot or continuously.

I have sockets now, will still have to figure how to deal with dbus, still thanks for reminder.

> Multiple instances of the same service can exist, as long as they don't have conflicting resource use, e.g. socket binds, single-writer paths.

That's not something sal will deal with, sal is only about definitions. I think it's not too hard to add multy service support.

> SAL-defined services should have a configuration as input and an abstracted service as output.

true

> The SAL does NOT do:
> service supervision
> logging stdout/stdenv
> userids, permissions, limits, timers, devices, mount points...
> These are the domain of the service supervisor, e.g. systemd for NixOS, supervisord, or even simply a user running things manually.

It does not, but it knows what features are supported by process manager.

> These options could be abstracted as follows: ...

That's up to process manager implementation that will be using sal. In docker, clearly services will not be abstracted like this. Still thanks for idea for later implementation.

> The SAL services should be functions that take a configuration and return an attrset with e.g.:

Sal services are schema definitions and not a function, how you implement them is up to process managers.

> Note that Type can only be "simple", "oneshot" or "forking" and the other types will need to be overridden when using systemd.

Thanks, i forgot for oneshot services, will add them.

> NixOS's systemd will need to know about PermissionsStartOnly=true

I'm working on abstraction that will define for each phase what privileges are needed, so no direct definition of this (limited) systemd speciffic option. This was mostly for directory creation in systemd and i'm abstraction storage too.

I have to add things i'm working on:
- storage abstraction (with access control lists)
- sockets support
- process privileges and process pre/post phases privileges
