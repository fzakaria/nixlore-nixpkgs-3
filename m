From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git-repo: 2.68.1 -> 2.75
Date: Tue, 01 Dec 2026 16:57:08 +0000
Message-ID: <596177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596177
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201165708.flO67-GAMyhVSUfKh9PyjfXhvVB0EvIA2XBnAL4T85Y@z>

Update git-repo from 2.68.1 to 2.75.

Changelog: https://android.googlesource.com/tools/repo/+log/v2.68.1..v2.75

Upstream added `import time` to the launcher, so `import-ssl-module.patch` did not apply. This change refreshes the patch context only; the patch still adds the same `import ssl` line.

Changes that users can see:
- When `clone-depth` or `repo init --depth` is set and the manifest does not set `sync-tags`, `sync-tags` now defaults to `false` (upstream `08b5438`). Shallow checkouts that need tags must set `sync-tags="true"`.
- `repo upload` refuses `--fix` together with `--no-verify` or `--ignore-hooks`.
- New: `repo config` subcommand, opt-in Smart Sync controls, `upload --ignore-remote-commits`, `gc --keep-manifest-projects`, `sync --force-jobs`, sparse checkout, git bundle v3 support.
- 2.75: in an agent session (`REPO_NON_INTERACTIVE=1`, or `AI_AGENT`/`ANTIGRAVITY_AGENT` set), `repo` prints plain output and stops with an error instead of asking a question. It also runs git with `GIT_TERMINAL_PROMPT=0`, `GIT_PAGER=cat` and `GIT_EDITOR=false`. Progress and color are off on `TERM=dumb`.
- 2.75: `sync`, `wipe`, `abandon` and `prune` refuse to change external linked git worktrees.
- 2.75: `sync.smartsync=true` without `<manifest-server>` gives a warning and a normal sync instead of an error. Default Smart Sync is off for standalone and local manifests.

The second commit changes `fetchRepoProject`: it uses `gitRepo` without `openssh` on `PATH`. `repo sync` runs `ssh -V` first. When the build UID has no passwd entry (for example with `auto-allocate-uids`), OpenSSH stops with "No user exists for uid ..." and `repo` exits. This is the failure in the earlier `nixpkgs-review-gha` run. The fetcher cannot use ssh (`HOME` is the build directory and `SSH_AUTH_SOCK` is not passed in), so without `ssh`, `repo` does not use it and the sync continues. The fixed-output hashes of `tests.fetchRepoProject` do not change. I reproduced the failure and the fix with `unshare --map-user=872480768`.

Smoke test: `repo init` and `repo sync` with a local `file://` manifest and project.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. Claude Code (claude-opus-5-5) did the update, the `fetchRepoProject` fix, the tests, and drafted this description. The commits have an `Assisted-by:` trailer. Tested on x86_64-linux only.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596177
base-commit: 309346a9fe2fd78a6ad358fbb148031348689ed8
