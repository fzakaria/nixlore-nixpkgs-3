From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] memcached: 1.6.45 -> 1.6.47
Date: Sat, 19 Dec 2026 23:00:40 +0000
Message-ID: <604840.c7876289574@nixpkgs.nixlore.dev>
In-Reply-To: <604840@nixpkgs.nixlore.dev>
References: <604840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604840#issuecomment-7876289574
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219230040.dmXf-LckcNv9dy2pRCF6juVgzuV6_V4Vu_yESg_ONqM@z>

## `nixpkgs-review` result (targeted)

Tested on `master` (the changed file is identical on `master` and `staging`): this commit cherry-picked as `b43cdd49d8e9b93d159046e34961dfbfdd111178`.

The bump causes ~4357 Linux rebuilds, almost all of them only through check inputs (`libmemcached` → `pylibmc` and `python-memcached` → `pymemcache`, both in Django's `nativeCheckInputs`). Instead of a full review, I reviewed the packages that build against or run memcached:

Command: `nixpkgs-review rev HEAD -p memcached -p memcachedTestHook -p libmemcached -p pgpool -p freeipa -p phpExtensions.memcached -p php83Extensions.memcached -p php84Extensions.memcached -p php85Extensions.memcached -p python3{13,14}Packages.{pylibmc,pymemcache,python-memcached,aiocache,flask-session}`

---
### `x86_64-linux`

  ✅ 18 packages built:

- freeipa
- libmemcached
- memcached
- memcachedTestHook
- pgpool
- phpExtensions.memcached (same derivation as php85Extensions.memcached)
- php83Extensions.memcached
- php84Extensions.memcached
- python313Packages.aiocache
- python313Packages.flask-session
- python313Packages.pylibmc
- python313Packages.pymemcache
- python313Packages.python-memcached
- python314Packages.aiocache
- python314Packages.flask-session
- python314Packages.pylibmc
- python314Packages.pymemcache
- python314Packages.python-memcached

Also passing: `nixosTests.memcached` and `memcachedTestHook.tests.simple`. A manual smoke test (text and meta protocol `set`/`get`/`incr`/`ms`/`mg`) gives the same output as 1.6.45.

Assisted by Claude Code (Claude Opus 5.5).
