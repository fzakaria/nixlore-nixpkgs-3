From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 18:14:57 +0000
Message-ID: <14207.c204061721@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-204061721
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we say "given that every linux user is likely to have glibc installed, there's no need to add it to any closure"?

We cannot compare `libc` to `OpenSSH`. `libc` is arguably the most fundamental library on a Linux system, and without it nothing works at all, so _of course_ we need it in `git`'s closure. `OpenSSH`, however, is an optional dependency for `git`. Furthermore, `git` cares very little about which particular version of `OpenSSH` it's given, it works with pretty much any functional `ssh` binary. So -- unlike in the case of `libc` -- omitting `ssh` from `git`'s closure is actually feasible. Whether we should include `OpenSSH` in `git` or not is not a decision we can make in terms of "right" or "wrong". The decision depends on how we prioritize several competing objectives, i.e.
1. ease of use,
2. closure size,
3. robustness.

People who prioritize (1) the highest probably want `OpenSSH` to be a part of `git`. Those who prioritize (2) the highest, clearly don't want that. And those who care about (3) the most probably lean towards _not_ including it for the reasons Eelco pointed out, while there's also a credible case to be made _for_ including it because this particular patch makes the choice of `OpenSSH` used by `git` deterministic, at least, which tends to improve robustness.

> When is it okay to say "every X is likely to already have Y so let's not bother adding it to the closure"?

Every time a dependency _can_ be omitted from the closure, someone will have a legitimate case for omitting it, and be it nothing more than "it saves disk space". On such an occasion, we typically want _both_. We want a version of `git` that uses a hard-coded path to `ssh` and we also want a version that finds `ssh` in `$PATH`. The way we usually achieve this is `override`, which gives us the best of both worlds. Still, the default choice we make in Nixpkgs affects our users because that's what everyone is downloading from Hydra, whereas overridden special variants tend to be obscure, not available in binary form, and less tested.
