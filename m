From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Tue, 23 Aug 2016 14:33:08 +0000
Message-ID: <11484.c241750915@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-241750915
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, this function uses `++` so it probably has O(n^2) performance.

In the worst case, assuming I (++) is lazy.

> It's probably possible to do this efficiently using
> `builtins.genericClosure`.

I'll look into that.

In any case, I didn't notice the evaluation time of this implementation
in my local branch for n=4..10. Not to mention the fact that NixOS
already has `strings-with-deps.nix` which does some crazy (++) stuff (I
can't really understand what it does exactly) that gets evaluated all
the time too.

> Still, it's better to deal with ordering at runtime (as systemd
> already does - this is only an issue because we don't have systemd in
> the initrd).

Personally, I fail to see why one would want to push for
systemd-specific NixOS instead of making NixOS more generic when
possible. E.g. lately I dream of having an an option to use something
simpler in place of systemd, e.g. OpenRC, because every second systemd
update breaks something on at least one of my machines, and policykit
and journald drive my crazy. (And in an ideal world, I'd want to have an
initd that evaluates nix-expressions.)
