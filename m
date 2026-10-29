From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] berd: init at 0.6.5
Date: Thu, 29 Oct 2026 18:04:11 +0000
Message-ID: <580616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580616
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029180411.JRXc1MjDDcYa7rwCQSjALgnpURW4hDNHoV4HsBXMbX8@z>

Adds Berd 0.6.5 from block/berd. Depends on #580909 (block-catch, same change here).

Berd bundles goose, and each Berd release note says which goose commit it was built with. 0.6.5 was built with aaif-goose/goose@361003ea3. That's not a goose release, it sits between 1.56.0 and 1.57.0. The goose-acp test below passes with goose-cli 1.60.2 from master, and with 1.55.0 too.

There are two tests now, `passthru.tests.sidecars` and a new `passthru.tests.goose-acp`. goose-acp starts goosed the same way Berd does and sends an ACP `initialize` over the websocket. It checks for protocol version 1 and agent name goose, and that a wrong token gets refused. It runs offline with no provider config, and it fails if goosed is swapped for a non-goose binary.

On Darwin the swift-rs and Catch pins (`swiftRsVersion`, `block-catch.version`) are checked against the Berd source. When a bump moves them, the build fails with a clear message and not some cryptic error. The swift-rs patch is waiting on upstream: Brendonovich/swift-rs#87.

nixpkgs-review: https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/48929439229
berd builds and both tests pass on x86_64-linux, aarch64-linux and aarch64-darwin (block-catch builds on darwin too).

Written with assistance from Claude Code (claude-opus-5-5) and Antigravity (Gemini 4 Hydrogen); reviewed, understood, and tested, with `Assisted-by:` trailers on commits.

## Things done

- [x] Follows the [automation/AI policy].
- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests at `passthru.tests`
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files
- [ ] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs

[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580616
base-commit: dc05b140f7f64eb02bbc772f89312040c8c9f96f
