From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Wed, 24 Dec 2014 03:13:43 +0000
Message-ID: <5246.c68022232@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-68022232
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't necessarily have to 'condemn' us to that degree --- I can
certainly conceive of an abstraction layer that allows for graceful
degradation of service behaviour depending on the capabilities of the
underlying init system. e.g. you could have services that default to
using socket activation if it's available, but if not will be run as
normal start-on-boot/some-runlevel services.

On Wed, Dec 24, 2014, at 01:03 AM, Eelco Dolstra wrote:

> I'm not in favor of a service abstraction layer. We've already had one
> (jobs) and it doesn't work very well, because you can't really prevent
> the semantics of the underlying init system from leaking through. For
> instance, the jobs attribute exposed Upstart's notion of dependencies
> between services, which is very different from systemd's.
> 
> Worse, this will condemn us to using no more than the greatest common
> denominator of init systems, which is pretty small. It means we won't
> be able to use any of systemd's great features (e.g. socket
> activation, startup notification, reliable stopping of services,
> sandboxing, etc.).
> 
> It also doesn't provide advantages on NixOS, since it only supports
> systemd.
> 
> Having a notion of data containers would be great though, but I think
> that's mostly orthogonal to the init system.
> 
> — Reply to this email directly or view it on GitHub[1].

Links:
1. https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67953439
