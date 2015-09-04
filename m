From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slock: cannot disable the out-of-memory killer for this process
Date: Fri, 04 Sep 2015 12:03:36 +0000
Message-ID: <9656.c137717637@nixpkgs.nixlore.dev>
In-Reply-To: <9656@nixpkgs.nixlore.dev>
References: <9656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9656#issuecomment-137717637
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> see https://groups.google.com/forum/#!topic/wmii/WnOzQIolWqw

The patches referred in this thread have been committed to their [git repository](http://git.suckless.org/slock/commit/slock.c?id=ba3acfc0dcf1d0603bd9d6bdee1e319339b1a509) and are present in the 1.2 release.

In the upstream `slock` master, there is an unreleased commit mentioning oom, [Slightly safer OOM killer disablement in linux](http://git.suckless.org/slock/commit/?id=0edbd2e0164a8c6cbad415e38083469041f29996).
I tried to apply it, but it didn't help.

As a note, on archlinux `slock` is working fine and they don't seem to apply any [particular patch](https://projects.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/slock).

As there are alternatives working fine like `slimlock`, it is not a big deal.
But it might be more user friendly to flag `slock` as broken until a solution is found?
