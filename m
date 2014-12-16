From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 16 Dec 2014 13:50:45 +0000
Message-ID: <5246.c67161685@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67161685
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to abstract the SAL. I started by reasoning that systemd is probably the most complete process supervisor and as such all other supervisors will implement subsets of what systemd does. The systemd manual says:

> A unit configuration file encodes information about a service, a socket, a device, a mount point, an automount point, a swap file or partition, a start-up target, a watched file system path, a timer controlled and supervised by systemd(1), a temporary system state snapshot, a resource management slice or a group of externally created processes.

**Let's draw lines**:
- In the SAL we are interested in "user"-oriented services that communicate via sockets, D-BUS or the filesystem, either one-shot or continuously.
- Multiple instances of the same service can exist, as long as they don't have conflicting resource use, e.g. socket binds, single-writer paths.
- SAL-defined services should have a configuration as input and an abstracted service as output.
- The SAL does NOT do:
  - service supervision
  - logging stdout/stdenv
  - userids, permissions, limits, timers, devices, mount points...
  - These are the domain of the service supervisor, e.g. systemd for NixOS, supervisord, or even simply a user running things manually.
- SAL use is optional, e.g. a NixOS-specific service can skip a definition in the SAL

**Abstraction**:
To keep the SAL abstract, the interface with the supervisor should be consistent. Systemd has these interesting [options for services](http://www.freedesktop.org/software/systemd/man/systemd.service.html):
- Type: simple, forking, oneshot and a few systemd-specific ones
- PIDFile/GuessMainPID
- ExecStart, Pre and Post
- ExecReload
- ExecStop and Post
- The other options probably apply to systemd only and are used for ordering or communication setup between the service and systemd.

These options could be abstracted as follows:
- `$out/bin/${salName}-(start|stop|reload)(|-pre|-post)`: wrappers for service actions. They should set the environment and configuration files for that instance of the service. If absent, the semantics of systemd apply, e.g. no `stop` means that the service will simply be killed.
- `$out/pidfile`: if present, a symlink to e.g. `/run/service.pid`. If absent, the service doesn't have a pidfile.

The SAL services should be functions that take a configuration and return an attrset with e.g.:
- `salName`: servicename + port or anything else that easily identifies the service
- `wrapper`: `$out` with the service wrappers
- `parameters`: All the non-specific systemd parameters: `Type PIDFile BusName BusPolicy RestartSec TimeoutStartSec TimeoutStopSec TimeoutSec SuccessExitStatus Restart RestartPreventExitStatus RestartForceExitStatus Sockets(?) StartLimitInterval StartLimitAction FailureAction`. Supervisors can ignore them if not implemented.

Note that `Type` can only be "simple", "oneshot" or "forking" and the other types will need to be overridden when using systemd. Furthermore, the time units can only be integer second counts.

**So...**

Relative to the current mongod example, the `/services` definition would be a function, returning a service wrapper for a given config. NixOS's systemd will need to know about `PermissionsStartOnly=true`.
A user could create their own mongod by defining a mongod config in `.nixpkgs/config.nix` and then installing the wrapper or using an environment definer that provides a supervisor for services.

Note that the `config.*` settings are still the domain of NixOS in this proposal. The SAL functions take direct configuration like the nixpkgs packages.

Thoughts on this?
