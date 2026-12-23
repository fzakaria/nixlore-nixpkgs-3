From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit / nix-prefetch-git: add support for sha256 Git repositories
Date: Wed, 23 Dec 2026 09:23:21 +0000
Message-ID: <584087.c7987098407@nixpkgs.nixlore.dev>
In-Reply-To: <584087@nixpkgs.nixlore.dev>
References: <584087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584087#issuecomment-7987098407
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@swsammy

> I've put together a fix for this also addressing [#589545](https://github.com/NixOS/nixpkgs/issues/589545)

Amazing, thank you for picking up some of this work!

> **Auto-detecting `--object-format` in `nix-prefetch-git` (no new `fetchgit` arg):**
>
>    * Keep `git init` + `git fetch` (rather than switching to `git clone`, which doesn't handle arbitrary commit hashes, pre-fetch `sparseCheckout`, or existing `leaveDotGit` hashes), and always pass `--object-format=<sha1|sha256>` explicitly so Git v3's default change doesn't break SHA-1 fetches ([Build failure: git.tests with `withBreakingChanges = true` and incoming default hash change #589545](https://github.com/NixOS/nixpkgs/issues/589545)).

I think `git clone` can handle sparse checkouts? Certainly it has `--sparse` and `--filter=...` arguments that look like they should handle things, although I haven't thought about them in depth. Which I mention for the sake of completeness rather than because I think it meaningfully changes anything here. I've been tempted by a complete `nix-prefetch-git` rewrite, but I expect that's a separate project!

>    * Detect the format from full 40/64-char hex `rev` with zero extra network calls, falling back to `git ls-remote` (using `--tags` when `ref` is `refs/tags/*` to avoid pulling tens of MB of refs on large repos) for tags/branches/`HEAD`/short revs, after proxy config is set.

Detecting the hash format based on the hash length sounds great. The big caveat is that plenty of uses of fetchgit have a tag in the `rev` parameter rather than a hash. I'd be very happy to see that behaviour formally deprecated, but I don't think we should be doing that straight away.  In any case, checking the hash length then falling back to `ls-remote` seems a very sensible approach.

>    * Is there any objection to the 40/64-char hex length fast path (trading off the edge case of a 40-char abbreviated SHA-256 hash) or keeping this purely inside `nix-prefetch-git` without adding a `fetchgit` argument?

I'm not particularly worried about a 40-character abbreviated sha256 hash, but ideally we'd provide an escape hatch of an argument to fetchgit, passed through to `nix-prefetch-git`, that explicitly specifies the hash format. If that were in the new code from the start, that'd be ideal from my perspective, but I'd be happy to defer that until there's a need for it.

> **`make_deterministic_repo` (`leaveDotGit = true`) on SHA-256:**
>
>    * `make_deterministic_repo` currently deletes `.git/config`, which strips `core.repositoryformatversion = 1` / `extensions.objectformat = sha256` and leaves a broken SHA-256 `.git`.
>    * Given the direction in [fetchgit subtests and fetching with `leaveDotGit = true` fails if Git has `withBreakingChanges = true` #571319](https://github.com/NixOS/nixpkgs/issues/571319) and [fetchgit: miscellaneous tidying #595660](https://github.com/NixOS/nixpkgs/pull/595660), would you prefer:
>
>      * **(a)** writing back a minimal deterministic `.git/config` containing only those two keys for non-SHA-1 repos (leaving SHA-1 untouched — verified zero hash drift on existing `leaveDotGit` tests and deterministic `fsck --strict`-clean output on SHA-256 repos & submodules), or
>    * **(b)** refusing `make_deterministic_repo` on SHA-256 repos the same way [fetchgit: miscellaneous tidying #595660](https://github.com/NixOS/nixpkgs/pull/595660) refuses reftables?

As I said in #571319, I'd be happy to see `leaveDotGit` completely banished, or at the very least rendered unusable in Nixpkgs by having non-deterministic outputs, so it's only useful during development/testing. That'd lean me towards (b).

That said, I wouldn't object to option (a); that seems like a reasonable approach while `leaveDotGit` is still an option, particularly given I don't believe you can clone a sha256 repo into something other than a sha256 repo, while it's entirely possible to disable reftables.

> **Tests:** Planning to add hermetic offline `file://` SHA-256 fixture tests (superproject + submodule, `rev`/`tag`, plus `GIT_DEFAULT_HASH=sha1|sha256` parity) to `pkgs/build-support/fetchgit/tests.nix` rather than depending on a third-party live SHA-256 repo.

Yeah, I like this. I've been playing around locally with a handful of vibe-coded tests that work this way, and it seems much safer than relying on third-party repos. I expect we'll continue to want some network clone tests, but being able to run tests offline is a real bonus.

(For similar reasons, I've contemplated making some of the fetchgit tests run as NixOS container tests, spinning up a Git server in one container and checking the fetchgit behaviour in another, but that's also a separate project!)
