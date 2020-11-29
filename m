From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 17:25:35 +0000
Message-ID: <87661.c735427627@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735427627
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Infinisil the most ideal spot for systemd hardening is upstream.

I think generally self-sandboxing is something more upstream projects should do *regardless* of `systemd`. For example if you restrict syscalls via seccomp BPF, the best way to do it would be the application itself, since you can even disallow things such as `clone` or `execve`, which is not easily possible via systemd (only if you use black magic™ and eg. use ptrace or LD_PRELOAD to inject the filter into the program).

The last point about breaking things is btw. exactly why I didn't start to add the the `confinement` module introduced a while ago to any NixOS modules yet, because it probably will break a lot of use cases I *probably* didn't think about because I don't use it in my systems. For example I *usually* run my PostgreSQL databases in separate network namespaces, which is fine since the listening socket is provided via systemd. However, this fails as soon as you start to use replication.

Personally, my approach is to set these settings on a per-service and per-machine basis for the services that I *care* about. For example I don't care about services like getty (which I usually disable anyway), the Nix daemon or any other service that's not exposed via network and confine all the services I **do** care about in such a way that they don't have access to *anything* else, including the services I don't care about :-)

Nevertheless, I do however still think that having a single option to restrict a service as much as possible is useful, maybe even on a global level, since whitelisting the features you actually care about is much easier than doing it the other way around.
