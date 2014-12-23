From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 23 Dec 2014 14:03:23 +0000
Message-ID: <5246.c67953439@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67953439
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not in favor of a service abstraction layer. We've already had one (`jobs`) and it doesn't work very well, because you can't really prevent the semantics of the underlying init system from leaking through. For instance, the `jobs` attribute exposed Upstart's notion of dependencies between services, which is very different from systemd's.

Worse, this will condemn us to using no more than the greatest common denominator of init systems, which is pretty small. It means we won't be able to use any of systemd's great features (e.g. socket activation, startup notification, reliable stopping of services, sandboxing, etc.).

It also doesn't provide advantages on NixOS, since it only supports systemd.

Having a notion of data containers would be great though, but I think that's mostly orthogonal to the init system.
