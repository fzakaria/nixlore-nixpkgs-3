From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Sat, 27 May 2023 17:34:09 +0000
Message-ID: <61580.c1565609703@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-1565609703
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, a separate `libpq` derivation still makes the most sense. Here's why:
- `libpq` is one of the most popular libraries out there. It's a dependency of every single application that connects to a postgres database. As such I feel it deserves special considerations.
- `libpq` will likely be used in variety of different ways (static linking, cross-compilation, etc.). Being an output of the entire `postgresql` derivation causes additional friction as it has to build a ton of additional dependencies that may or may not work in those configurations. By minimizing the number of build-time dependencies we make the whole build process much smoother.
  - Having something like `pkgsCross.aarch64-multiplatform.libpq` just work is much nicer than playing whack-a-mole with `(pkgsCross.aarch64-multiplatform.postgresql.overrides { ... }).lib`, trying to figure out which magic set of overrides it will work with (or break in the next nixpkgs release).
- Changing `postgresql.lib` to only include `libpq` is a breaking change and has so far caused a ton of bike-shedding conversations on what it should be, while 4 years later we're the only major package repository that doesn't ship this.
- We don't need multiple packages of libpq.  `libpq` is guaranteed to be backwards compatible so it only needs to be based on `postgresql_<latest>.src`.
- Having one additional package that builds in under a minute in a package repository of 80k+ is not a serious concern
- `libpq` is really easy to package on its own.

I opened a Draft MR based on @teburd's work to hopefully move something forward: https://github.com/NixOS/nixpkgs/pull/234470
