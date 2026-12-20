From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fetchurl, fetchipfs: fail stalled downloads, resume only while they grow
Date: Sun, 20 Dec 2026 00:16:10 +0000
Message-ID: <604865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604865
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220001610.-VdoPjDkOuhwi-zRYyen9w9Jp11Hv12byIDJEiUhA-g@z>

Fixed-output fetches could hang or loop forever:

- **Stalls.** Without a low-speed limit, curl waits forever on a server that stops sending. fetchurl now passes `--speed-limit 1 --speed-time "${NIX_STALLED_DOWNLOAD_TIMEOUT:-300}"`. 300 s is the default of Nix's `stalled-download-timeout`. `NIX_STALLED_DOWNLOAD_TIMEOUT` is added to `impureEnvVars`, the same way as `NIX_CONNECT_TIMEOUT`.
- **Resume loops.** `tryDownload`, and both fetchipfs loops, ran curl again for as long as it exited 18. A server that kept cutting the transfer off without sending more data looped forever, and a stall (28) was never resumed. They now resume after any failure except 22 (`--fail`), and only while the file grows. Growth counts from what the file held when the URL was first tried, so data left by an earlier mirror is not counted as progress. The fetchipfs url path now writes to an explicit `--output` instead of `-O`, so it can resume.
- **fetchipfs fallback.** A failed daemon download left `$ipfs.tar` behind. The url path's `mv $(echo *) "$out"` then failed even when the url download succeeded.

Every fetchurl `.drv` changes, but no package output path does. The ~120 rebuilds per platform are all `tests.*` that salt their names with a fetcher's `.drv` hash (`testers.invalidateFetcherByDrvHash`), so they rerun on purpose.

### Testing
- New tests use a mock curl: `tests.fetchurl.{stall-limit,partial-download-resumes,partial-download-gives-up,partial-download-stops-growing,next-url-gives-up,http-error-gives-up}` and `tests.fetchipfs.*` (new attrset).
- Each new resume or give-up test fails on the old builder or on a mutated growth check, and passes after the change.
- `nix-build -A tests.fetchurl -A tests.fetchipfs` passes on x86_64-linux. Not run on Darwin.

Each commit has a git note with its manual testing and decisions: `git fetch https://github.com/asmundo/nixpkgs refs/notes/commits:refs/notes/asmundo && git log --notes=asmundo`.

### Known limits
- curl's own `--retry 3` still runs inside each resume, so a stalled URL can take up to 4 × the timeout per attempt.

Written with Claude Code (Claude Opus 5.5); every commit has an `Assisted-by:` trailer. I reviewed and tested the changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604865
base-commit: dc6eb5a19163df62e08ae518a251dd1142e55347
