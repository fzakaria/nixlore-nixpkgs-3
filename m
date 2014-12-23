From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Tue, 23 Dec 2014 14:43:45 +0000
Message-ID: <5246.c67957240@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-67957240
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not in favor of a service abstraction layer. We've already had one (`jobs`) and it doesn't work very well, because you can't really prevent the semantics of the underlying init system from leaking through. For instance, the `jobs` attribute exposed Upstart's notion of dependencies between services, which is very different from systemd's.

And the reason was that we didn't have two implementations to see the
problems clearly from the very beginning.

> Worse, this will condemn us to using no more than the greatest common denominator of init systems, which is pretty small. It means we won't be able to use any of systemd's great features (e.g. socket activation, startup notification, reliable stopping of services, sandboxing, etc.).

Actually, SAL is able to provide more information for the supervisors 
that want to use it.

> It also doesn't provide advantages on NixOS, since it only supports systemd.

Which could be improved, too.

Also, just like we try to keep most packages in NixPkgs portable to
non-NixOS, it can be a good idea to keep most simple services in NixOS
portable to other supervisors.
