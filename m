From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Mon, 15 Aug 2016 05:27:18 +0000
Message-ID: <17501.c239731767@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-239731767
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this has to be addressed on the host OS side of things. As a short-term solution, I'll push a patch that conditionally permits `chmod +s` if the user has configured Nix to do sandboxed builds. Non-NixOS users will have to do so manually. Setting sysctls from within the build environment is not viable.

Disabling chroot restrictions makes it easier for privileged processes to break out of a chroot jail, so it's kind of terrible to do so just to support an action that occurs every once in a while (or only very rarely for users primarily relying on binary substitutes), but for now that is the easiest way to go. That said, it's not like you're auto-owned by relaxing the chroot restrictions (you might be if you tend to run network facing daemons as root that rely on chroot for security, though).

Ideally, we'd rely on RBAC to selectively grant permissions as and when needed. A close second would be to disable the restrictions before the build and re-enable them afterwards, but it's not clear to me how to make that user-friendly, suggestions are welcome.
