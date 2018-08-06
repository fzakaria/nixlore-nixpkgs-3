From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 06 Aug 2018 13:14:04 +0000
Message-ID: <38698.c410703501@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-410703501
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more changes:

  - There's a new `.withPackages` combinator exposed from every package set, which allows you to drop into a Nix shell with postgres+plugins inside a `buildEnv`. This is mostly useful for doing upgrades or demonstrations, but in the future could be useful for other things, too (for example: packing PostgreSQL Docker images along with extensions, using Nix).
  - PGXS previously did not respect `PREFIX` during builds, meaning every Postgres extension had to have a custom, hackily written `installPhase`. I have fixed PGXS' to obey `PREFIX`, meaning `make install PREFIX=/nix/store/...` now works for the majority of extensions, so their installPhases can be removed. This is also necessary for JIT support, which requires shipping bitcode files during `installPhase`, and would be tedious to write correctly over and over again; it just doesn't scale. Some packages may still require minor patches to work correctly (such as CitusDB)
  - JIT support for PostgreSQL 11 has been extended and should be "Ready to Ship" -- I fixed most glaring problems with this feature. Please see the corresponding `postgres11` commit messages for details. The net result though is that `postgresql11.out` itself will bloat from about ~130MB to ~400MB due to needing `libLLVM.so`, but everything else should be fine. (In particular, `libpq`-based clients will not bloat at all). This feature is not enabled by default however, as I'd like to at least make sure this bloat/LLVM dependency is acceptable (especially because `postgresql` is part of the `-small` channels.)
  - There's now a section for doing simple, `pg_dumpall`-based upgrades in the manual. It uses the `.withPackage` technique for showing a demonstration upgrade, since you want newer `pg_dumpall` tools.

I think this branch now fixes everything I set out to tackle, and then-some.
