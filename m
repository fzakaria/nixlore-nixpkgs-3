From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tmuxPlugins.minimal-tmux-status: track the default branch in updateScript
Date: Wed, 30 Dec 2026 13:07:00 +0000
Message-ID: <609420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609420
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stacked on #609419: only the second commit is this PR's change (the branch sits on top of #609419's branch). Cross-fork stacks are not supported on GitHub, so this targets `master` and will be rebased once #609419 merges.

`mkTmuxPlugin` gains an `updateScriptArgs` passthrough for `nix-update-script`. `minimal-tmux-status` has no releases or tags, so plain `nix-update` (stable mode) finds no version; `--version=branch` makes `passthru.updateScript` bump `rev` to the latest commit and set `unstable-YYYY-MM-DD`, which is what the automated updaters run.

Testing:
- `nix-update --version=branch tmuxPlugins.minimal-tmux-status` on a tree at `0-unstable-2026-09-07` proposes `0-unstable-2026-10-30` with rev `55476bf82e57` and the expected hash
- `nix eval` of `tmuxPlugins.minimal-tmux-status.updateScript` shows `[ nix-update --version=branch ]`
- built on aarch64-darwin

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609420
base-commit: 0adb31eb5bb6fd88388a0d81c2fde49a9440579d
