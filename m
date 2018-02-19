From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can we tune "ghc -j" by passing appropriate +RTS flags?
Date: Mon, 19 Feb 2018 22:25:19 +0000
Message-ID: <35205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35205
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixpkgs`' Haskell builder currently invokes GHC with `-j $CORES`. While at first glance this may seem reasonable, I would argue that this does more harm than good in most cases, especially on larger machines. The problem is that parallel Haskell programs generally scale poorly without at least some amount of RTS tuning.

Specifically, garbage collection synchronization tends to be very expensive with large core counts. GHC's runtime system recently grew the `+RTS -qn` [flag](https://downloads.haskell.org/~ghc/8.2.1/docs/html/users_guide/runtime_control.html#rts-flag--qn) for this reason. To make matters worse, the heap nursery is by default sized to fit in cache, which results in very frequent GC.

While it's hard to make any general statements regarding efficient runtime configurations, I suspect the following policy would be better than the status quo:

 * Set `+RTS -qn` to `max($CORES, 6)`; this caps the number of capabilities that will be used for parallel garbage collection, reducing the cost of GC synchronization.
 * If `$CORES > 1` then set `-+RTS -A 32M`; this increases the size of the nursery, trading some cache locality for fewer GC pauses.

Note, however, that this prescription is derived from intuition, not measurement.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35205
