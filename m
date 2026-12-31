From: "tobias-pocket" <tobias-pocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.aiormq: 9.6.4 -> 7.2.8; aio-pika: drop pythonRelaxDeps
Date: Thu, 31 Dec 2026 07:17:01 +0000
Message-ID: <609730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609730
X-GitHub-Login: tobias-pocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aiormq 9.6.4 was a mistakenly published release that upstream has since yanked (mosquito/aiormq#229). The current upstream release is 7.2.8.

aio-pika 10.x requires `aiormq>=7.2.4,<8`. Its robust channels use `Channel.on_consumer_cancel_callbacks`, which aiormq 9.6.4 lacks, so `connect_robust()` fails with an `AttributeError` when it opens a channel. `pythonRelaxDeps` on both packages hid the mismatch.

Changes:
- aiormq: 9.6.4 -> 7.2.8. Drop `pythonRelaxDeps = [ "pamqp" ]`, because 7.2.8 accepts the packaged pamqp 6.0.0. Update the `uv_build` constraint patch, which no longer matched, and use `--replace-fail`.
- aio-pika: drop `pythonRelaxDeps = [ "aiormq" ]`, so the runtime dependency check catches a mismatch like this one.

The version number goes down, but that is intended: 9.6.4 never existed as a real release line, and #557968 (-> 10.0.0) points at a version that doesn't exist upstream.

Fixes #608543

## Things done

- Built `python313Packages.{aiormq,aio-pika}` and `python314Packages.{aiormq,aio-pika}` on x86_64-linux. The runtime dependency check passes without the relaxes.
- Called aio-pika's `RobustChannel._on_open` against a real `aiormq.Channel` on both interpreters. It succeeds now; before this change it fails with the `AttributeError`.
- Reverse dependencies: the only other in-tree reference is `django-health-check`, which lists aio-pika only as an optional dependency, so its derivation doesn't change. It currently fails to build on master, for an unrelated reason: `flit_scm` wants `flit-core~=3.5` and finds 4.2.0.

Please backport to `release-26.11`, which ships the same broken pair.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609730
base-commit: 2996381a2e5e795cb45c4fa0d24255d4684a71f1
