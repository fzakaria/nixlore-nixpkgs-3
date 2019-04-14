From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preview: add Shenandoah GC to openjdk packages by default
Date: Sun, 14 Apr 2019 01:00:17 +0000
Message-ID: <37722.c482908671@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722#issuecomment-482908671
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A package option would be the least intrusive way to introduce this feature.

I disagree.

> Mainly because seems not clear what other effects Shenandoah has when -XX:+UseShenandoahGC.

There is no difference except this GC is enabled and compiled in (the backport Shenandoah branches are always merged to stable JDK branches with no other differences, ports normally need to deal with a little code movement and that's it). That's why I enabled it unilaterally.

> Having a package option makes it very explicit whether Shenandoah is used in nixpkgs.

I don't agree adding options for everything is necessary, even in this case. But It doesn't actually matter in the long run anymore, because Shenandoah is part of JDK 12 officially, finally (as well as ZGC in JDK11). So this should be closed, regardless.
