From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Wed, 29 Nov 2017 01:49:27 +0000
Message-ID: <32084.c347725817@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-347725817
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin: Sure, that's no problem once we have a parser that uses proper data structures for the patches. On the other hand, however I was thinking about writing such an implementation in Haskell and parser combinators, but that would increase the closure size of `fetchpatch` a lot and also probably won't work that well because we probably have `fetchpatch` in the dependency graph of GHC (haven't checked).

So I'd like to amend my comment in a way that it's still probably better to patch `patchutils` to use proper data structures instead of that painful `getline`-based state-all-over-the-place parser that it's currently using and also add options to it for our main use case, which is bringing the patch into a form which deterministic in its output.

**edit:** Rewriting the parser of `patchutils` also has the advantage that the project already has a comprehensive test suite, which should make it a bit easier to implement.
