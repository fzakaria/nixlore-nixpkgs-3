From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-daemon: add support for 'idle' IO scheduling class
Date: Mon, 13 Feb 2017 11:08:23 +0000
Message-ID: <22672.c279357216@nixpkgs.nixlore.dev>
In-Reply-To: <22672@nixpkgs.nixlore.dev>
References: <22672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22672#issuecomment-279357216
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I feel we should remove options like `daemonIONiceLevel` (and certainly not make them more complicated), because they just alias systemd options in an ad hoc way. Systemd provides two dozen or so resource control directives, and we have lots of services, so that's hundreds of options we could potentially add. I think it's better to use the generic mechanism, e.g.
```
systemd.services.nix-daemon.serviceConfig.IOSchedulingClass = "idle";
```
because this is well-documented in the `systemd.resource-control` manpage, and generalizes to any systemd service, not just `nix-daemon`.

It's also debatable whether using the `idle` class is a good idea for `nix-daemon`. On a I/O-loaded system, doesn't this mean that builds might never finish?
