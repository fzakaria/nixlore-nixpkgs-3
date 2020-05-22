From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow mpv to use youtube-dl provided at runtime
Date: Fri, 22 May 2020 12:13:20 +0000
Message-ID: <88136.c632661118@nixpkgs.nixlore.dev>
In-Reply-To: <88136@nixpkgs.nixlore.dev>
References: <88136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88136#issuecomment-632661118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idea is that I think most users expect their installations to have an effect on the usage of an executable by another program. Not to mention recompilation.

One of the goals of Nix is determinism. This expectation goes against it and so it is wrong. IMHO having packages take dependencies from the environment is harmful since it strengthens this incorrect expectation.

Of course, it is not feasible to have fully deterministic dependencies in all cases but here it is rather easy so we should do it.

> Hence I'd vote for even removing any `$PATH` modifications in the wrapper, but as this will be incompatible with what some users' usage of this derivation, the least we can do is to use `--suffix` and not `--prefix`.

And now when youtube-dl changes API and people will get hard to diagnose mismatches. Using packages from single nixpkgs commit guarantees compatibility (modulo bugs that should have been caught in review); taking things from `PATH`, all bets are off.
