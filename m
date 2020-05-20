From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Wed, 20 May 2020 13:04:17 +0000
Message-ID: <77714.c631460339@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-631460339
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, well I am able to verify just about everything _but_ the tensorflow packages.
`django-versatileimagefield` needed `python_magic` to build, so I added that as `django-versatileimagefield` _does_ depend on pillow.

I think the only package I found aside from that with a related issue would have been `python3(7|8)Packages.batchgenerators`: `Could not find a version that satisfies the requirement pillow<7.1 (from batchgenerators==0.20.0)` (I also checked 0.20.1).

All other errors I encountered were either due to failing tests (e.g. `python38Packages.apache-airflow - failed install tests - "sqlite3.OperationalError: no such table: log"`) or unsatisfied dependencies (`python37Packages.optuna - Could not find OpenBLAS`)

I figure we could get a cleaner report if all the tensorflow packages would build, but I haven't been able to get a run that builds such packages on any of my machines so far.

Building these packages on their own does seem to work, with the exception of e.g. `pytorchWithCuda`, which encounters a linker error after the `buildPhase`.

___

TL;DR - I found two packages that depend on Pillow that were failing and not already broken (and not related to tensorflow).
I bumped one (`django-versatileimagefield`) to fix said issue, but the other (`batchgenerators`) is still broken due to unmet version requirements.

___

@FRidh @jonringer thoughts on what I should do next?
