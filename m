From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: disable parallel building
Date: Sun, 23 Dec 2018 00:15:41 +0000
Message-ID: <52597.c449605561@nixpkgs.nixlore.dev>
In-Reply-To: <52597@nixpkgs.nixlore.dev>
References: <52597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52597#issuecomment-449605561
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the wrong values, honestly O:).

On the machine itself, `nix show-config` reports:
```
cores = 0
max-jobs = 20
```
However it almost exclusively is used for remote builds,
which for whatever reason I have set to use `maxJobs = 16`.

I'm not sure what settings end up getting used, to be honest.
Happily they're fairly close anyway :).

These settings / machine are especially bad for GHC builds
(as built by nixpkgs anyway), but were set when I mostly built
LLVM repeatedly (all-in-one).  I suspect often jobs ends up producing ~ 32x32
processes stomping on each other's caches-- IIRC we ask make
to use system load to avoid this sort of thing, but I don't know
a)how well that works and
b)if other non-make-based builds are similarly configured or can be

Oh well, without measurements it's hard to say and this is
geared for quicker/full utilization on short focused build stacks
(where I'm more likely waiting on result) potentially
at cost of longer overall build times for huge rebuilds
that take a day or more anyway.

FWIW it's 4-socket NUMA-- frankly I'm not entirely sure what sort
of scheduling/page-migration/whatever is done, relevant, etc.
but would certainly be interested in anyone's experience with
such.  It works well enough but in presence of many parallel
builds seems to do worse than it should.

Anyway, hope that answers your question.

Laptop build that seems to work is 4 cores/8 threads;
if a build dependency is missing the raw job count
can make the difference... it can take N+1 jobs
to observe a problem that will near-never trigger
with N jobs...

All that aside, disabling parallelism seems good here
if multiple folks are seeing issues that aren't seen
without it! :)

On Fri, 21 Dec 2018 03:26:06 -0800, markuskowa <notifications@github.com> wrote:
> @dtzWill what settings do you use for `maxJobs` and `buildCores` on your 32 core builder?
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/52597#issuecomment-449363941Non-text part: text/html
