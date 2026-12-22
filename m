From: "swsammy" <swsammy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit / nix-prefetch-git: add support for sha256 Git repositories
Date: Tue, 22 Dec 2026 23:36:04 +0000
Message-ID: <584087.c7972002992@nixpkgs.nixlore.dev>
In-Reply-To: <584087@nixpkgs.nixlore.dev>
References: <584087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584087#issuecomment-7972002992
X-GitHub-Login: swsammy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @me-and @ShamrockLee,

I've put together a fix for this also addressing #589545 and wanted to check a couple of things. Could I please get your thoughts on the below?

1. **Auto-detecting `--object-format` in `nix-prefetch-git` (no new `fetchgit` arg):**

    - Keep `git init` + `git fetch` (rather than switching to `git clone`, which doesn't handle arbitrary commit hashes, pre-fetch `sparseCheckout`, or existing `leaveDotGit` hashes), and always pass `--object-format=<sha1|sha256>` explicitly so Git v3's default change doesn't break SHA-1 fetches (#589545).
   - Detect the format from full 40/64-char hex `rev` with zero extra network calls, falling back to `git ls-remote` (using `--tags` when `ref` is `refs/tags/*` to avoid pulling tens of MB of refs on large repos) for tags/branches/`HEAD`/short revs, after proxy config is set.
   - Is there any objection to the 40/64-char hex length fast path (trading off the edge case of a 40-char abbreviated SHA-256 hash) or keeping this purely inside `nix-prefetch-git` without adding a `fetchgit` argument?
2. **`make_deterministic_repo` (`leaveDotGit = true`) on SHA-256:**
   - `make_deterministic_repo` currently deletes `.git/config`, which strips `core.repositoryformatversion = 1` / `extensions.objectformat = sha256` and leaves a broken SHA-256 `.git`.
    - Given the direction in #571319 and #595660, would you prefer:
      - **(a)** writing back a minimal deterministic `.git/config` containing only those two keys for non-SHA-1 repos (leaving SHA-1 untouched — verified zero hash drift on existing `leaveDotGit` tests and deterministic `fsck --strict`-clean output on SHA-256 repos & submodules), or
     - **(b)** refusing `make_deterministic_repo` on SHA-256 repos the same way #595660 refuses reftables?
3. **Tests:** Planning to add hermetic offline `file://` SHA-256 fixture tests (superproject + submodule, `rev`/`tag`, plus `GIT_DEFAULT_HASH=sha1|sha256` parity) to `pkgs/build-support/fetchgit/tests.nix` rather than depending on a third-party live SHA-256 repo.

Let me know whatcha think, cheers.
