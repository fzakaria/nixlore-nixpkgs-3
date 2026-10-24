From: "YoanWai" <YoanWai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] agent-manager: init at 0.51.0
Date: Sat, 24 Oct 2026 16:50:25 +0000
Message-ID: <578383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578383
X-GitHub-Login: YoanWai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261024165025.-crzwpHbCu3N5GldPlMrpJc5jBjHbEXTCFF9S52jGBE@z>

Agent Manager is a Go terminal UI that runs coding agent CLIs (Claude Code, Codex, OpenCode, Gemini CLI and others) side by side, each in its own tmux session, with live status, a project tree and diff review.

- Homepage: https://agent-manager.dev
- Source: https://github.com/YoanWai/agent-manager
- Release: https://github.com/YoanWai/agent-manager/releases/tag/v0.43.1
- License: Apache-2.0

Notes for review:

- Needs Go 1.27.3 (go.mod), so it uses `buildGo127Module`.
- `git` and `tmux` are added to the wrapper PATH, since the program looks both up at runtime.
- Only the root package is built (`excludedPackages` drops `examples` and `tools`), so the whole test suite runs.
- Five tests are skipped, each with a comment in the file: two need a git checkout (the fetched source has no `.git`), one calls `touch` through `/usr/bin:/bin`, and two start a pane with `/bin/dash`. None of these paths exist in the build sandbox.
- The version is injected with `-X main.version`, matching upstream's goreleaser config. The binary already detects `/nix/store` installs and disables self-update.
- I am the upstream author of this program.
- This PR was prepared with Grok Bot, an LLM-based assistant. The commit carries an `Assisted-by:` trailer, and this description was drafted with the same tool.
- The first commit adds me to the maintainer list, and the package lists me as maintainer.
- Tested on x86_64-linux only. The package was not built or tested on aarch64-linux, aarch64-darwin or x86_64-darwin.
- `nixpkgs-review` (x86_64-linux, run on the two commits applied to nixpkgs master 46adeb084) built one package, `agent-manager`, and nothing else rebuilt.
- The package has no `passthru.tests`, and no NixOS module or test is added. `versionCheckHook` runs as an install check.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578383
base-commit: 3ad007ab9a1d977ffed40d7429b418eaa3615dbc
