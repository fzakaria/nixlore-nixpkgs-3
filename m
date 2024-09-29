From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Sun, 29 Sep 2024 14:17:39 +0000
Message-ID: <61580.c2381375407@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-2381375407
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm summarizing the current state:
- Since #61581 systemd support is only enabled if supported on the platform.
- Since #294504 the lib output is only 724K.
- In #345289, `pkgsStatic.postgresql` will successfully build - which surely was a big motivator for this issue, too.

That's all stuff that everybody seemed to agree on was a good idea.

It was also [proposed](https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-498156009) to have a separate `libpq` attribute to be able to update libpq users independently from users of the server package. libpq is backwards-compatible in general, so it generally makes sense to use the latest libpq whereever possible. This would make it easier to do so.

In #294504, we discussed different approaches without building a separate derivation, but ultimately took it out before merge, because this approach just doesn't work well:
- `libpq = postgresql_latest.lib` will not do it, because downstream users might also need the `-dev` output, e.g. for pkg-config files.
- `libpq = postgresql_latest` is pointless - because this would *include* the whole server, which just opens the door to accidentally use it for things where `postgresql` should have been used - thus giving us no better guarantee about updatability of `libpq` to a new major version.
- Any variant where `libpq` uses the `pg_config` from `postgresql_latest` (i.e. via symlinking, copying libs to a new derivation or so) would always have the problem that `pg_config` will refer to the `postgresql` output directly, not to `libpq`. This will break any reference checking (e.g. `disallowedReferences = libpq`).
TLDR: This isn't going to be good.

Multiple proposals / PRs have been made to build `libpq` as a separate derivation and not just an alias to `postgresql_latest`. @szlend provided good arguments in https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-1565609703.

Those proposals don't say anything about whether `libpq.so` or `libpq.a` would **remain** in the `postgresql` package at the same time? There were [some arguments](https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-493154280) that seemed to assume that this wasn't the case, and thus downstream users would need to use `buildInputs = [ libpq postgresql ]`, if they needed more than what is provided by the `libpq`. I don't think this makes sense - the postgresql package should still provide the same libraries. Once you depend on the full package, the additional 700K in size really don't matter at all.

This leaves us with only argument **against** building a separate `libpq`: [Number of (re-)builds](https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-493154280). It was argued that a separate package would lead to more rebuilds required. I think the opposite is true. I worked on the postgresql package a lot in the last couple of months, and every change to its derivation causes a huge number of rebuilds. Most of the dependencies are only because downstream users depend on libpq - but almost none of my changes were lippq related. CI having to rebuild more than 5k packages each time, just because we make a small change to the server part? A waste of resources. If we were to split a separate `libpq` derivation, I'm pretty sure it would be changed **much less** - and the `postgresql` package should have **much fewer** reverse dependencies. Win, win!

A separate `libpq` would surely help with cross-compiling efforts, but we could take this one step further: One hazard for cross-compilation is surely `pg_config`, because it can't be executed if the hostPlatform is different enough from the buildPlatform. We could just **not** provide `pg_config` for `libpq` and instead rely on pkg-config instead. This would mean that only packages not using pg_config could depend on `libpq`, thus increasing the likelihood of support cross compilation. All packages, which rely on pg_config, can still use `postgresql` like they do right now. Furthermore, we could use the new meson based build system for the `libpq` package, which was shipped for the first time with PostgreSQL 16. We can't really use it for `postgreql`, yet, because it's not feature complete - but for everything libpq related it should be more than enough. In general cross-compiling should be much better supported if done via meson.
