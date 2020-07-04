From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Sat, 04 Jul 2020 21:37:58 +0000
Message-ID: <67413.c653815366@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-653815366
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TL;DR**: I am going to stick with contributing to [angr/nixpkgs](https://github.com/angr/nixpkgs), and won't spend time or energy trying to package `angr` (and its dependencies) here.

---

Because it's being "cutting-edge" by nature (developed in a academic research environment), I don't think it is worth trying to put `angr` (nor the dependencies the `angr` team develops - `archinfo`, `claripy`, `cle`, `pyvex`, etc.) in `nixpkgs`.

  * They have now a "fast" release cycle: they started doing a "stable" release every week, but slowed down lately (unsure why, but might be related to the fact that the process is not completely automated - so dependent on the workload of the core contributors);
  * Their definition of "stable" is... disconcerting: they often rely on non-stable features of their dependencies, or custom forks. See angr/cle#255, angr/cle#257 for recent examples of that;
  * They sometimes introduce dependencies that might not be up to `nixpkgs` expectations: a recent example is [`pyxbe`](https://pypi.org/project/pyxbe/) (one maintainer, created recently, so hard to tell if it won't become stale).

Which means that updating the `angr` package would often requires repackaging dependencies, sometimes creating expression for custom forks.
Plus, if one wanted to keep up with their "fast" release cycle, it would imply a decent amount of maintenance here.

Quoting myself from a comment above, I believe NUR is more adapted.:
> This would be much less troublesome to maintain (less load on nixpkgs, lower standards for custom packages), especially considering the poor state of their engineering practices (although they are deploying efforts to improve it).
