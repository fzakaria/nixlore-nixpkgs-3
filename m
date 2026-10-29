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
Message-ID: <20261029180411.dEvpzzrOey8zz68fjEUp-uPJwc7a_YzFZjTbXVhRNQ4@z>

Depends on #580909

Packages berd 0.6.5, rebased onto master.

A few things to note in this build:
- `goose`: 0.6.5 was built against `aaif-goose/goose` commit `361003ea3`
(between 1.56.0 and 1.57.0, per the 0.6.5 release note, see block/berd#456), and works with `goose-cli`
1.60.2 on master.
- `sherpa-onnx`: patched `berd-call` from `~1.12.40` to `2.0.4` because the
2.0.4 ABI change on master segfaulted `session_protocol` (reported at
block/berd#495). Added `zstd` to `buildInputs` so `zstd-sys` finds `libzstd`
on `aarch64-darwin`.
- `berd://` deep links: `cargo-tauri` 2.13.0 on master now writes `Exec=berd
%U` in `Berd.desktop` (tauri-apps/tauri#15929), so no workaround needed.
- Tests & checks: `passthru.tests.sidecars` (now also checks the desktop
file `MimeType` and `Exec` on Linux), `passthru.tests.goose-acp` (offline
ACP `initialize` + bad-token check against bundled `goosed`), and
Darwin-only version-pin checks for `swiftRsVersion` and
`block-catch.version` (0.5.1).
- `swift-rs` patch comment points to Brendonovich/swift-rs#87
(NixOS/nixpkgs#590363 is closed).

Tested:
- `nixpkgs-review` on `x86_64-linux`, `aarch64-linux`, and `aarch64-darwin`
passed before the `sherpa-onnx` 2.0.4 patch (`sidecars` and `goose-acp`
green), and `goose-acp` also passed locally with `goose-cli` 1.55.0 and
1.60.2.
- With the `sherpa-onnx` 2.0.4 patch, all three platforms built and passed
`framed_hello_reports_input_initialization_failure_before_ready`.
- Rebased onto master and ran `nixpkgs-review` on `x86_64-linux` and `aarch64-linux` (https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/51069742441) and `aarch64-darwin` (https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/51080636606).

Written with assistance from Claude Code (claude-opus-5-5) and Antigravity
(Gemini 4 Hydrogen); reviewed, understood, and tested, with `Assisted-by:`
trailers on commits.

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
base-commit: 61fa3b3b04a3d1a25e1694d72a8beedf6f9b7148
