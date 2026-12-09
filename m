From: "Xitonight" <Xitonight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sesh: 2.34.0 -> 2.40.0
Date: Wed, 09 Dec 2026 23:23:23 +0000
Message-ID: <600090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600090
X-GitHub-Login: Xitonight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209232323.SA3xx5L-tbyuZ_li9587JrU4r4eFvhibdWKTZVK7Rvg@z>

Bump `sesh` from 2.34.0 to 2.40.0 and add myself (`xitonight`) to `meta.maintainers`.

- Changelogs:
  - [v2.40.0](https://github.com/joshmedeski/sesh/releases/tag/v2.40.0)
  - [v2.39.0](https://github.com/joshmedeski/sesh/releases/tag/v2.39.0)
  - [v2.38.0](https://github.com/joshmedeski/sesh/releases/tag/v2.38.0)
  - [v2.37.0](https://github.com/joshmedeski/sesh/releases/tag/v2.37.0)
  - [v2.36.0](https://github.com/joshmedeski/sesh/releases/tag/v2.36.0)
  - [v2.35.0](https://github.com/joshmedeski/sesh/releases/tag/v2.35.0)
- Diff: https://github.com/joshmedeski/sesh/compare/v2.34.0...v2.40.0

### Key changes between 2.34.0 and 2.40.0:
- **v2.40.0**:
  - Browser extension support (`sesh browser install`) for opening GitHub repos/issues/PRs directly in a session or worktree
  - Connect to an exact window or pane (`sesh connect "$TMUX_PANE"`, `"$REX_BLOCK"`, `session:window`)
  - Default scripts under `[scripts.defaults]` and `[default_worktree]` defaults (plus host matching on worktree blocks)
  - Kill running sessions from Rex `"ui"` palette (`ctrl+x`) and `browse` key for worktree issues/PRs
  - Faster Rex picker switching (background cache refresh), `sesh last` toggle fix on Rex, remote Rex plugin actions, and `sesh clone` URL normalization fixes
- **v2.39.0**:
  - Built-in frecency store in `$XDG_DATA_HOME/sesh/frecency.txt` (zoxide no longer required; auto-imports zoxide history on first run)
  - `sesh rex install` / `uninstall` for managing the Rex `init.lua` plugin (including experimental `mode = "ui"` command palette mode)
  - `sesh scripts list|picker|run` for project scripts (justfile, Makefile, package.json, or configured `scripts`)
  - `preview_command` support for custom `[[source]]` blocks
  - `[tui]` renamed to `[picker]` (with `[tui]` kept as deprecated)
  - Whole-word match ranking in pickers, Wayland/X11 clipboard fix (`atotto/clipboard`), and case-insensitive worktree URL matching
- **v2.38.0**:
  - Cached multiplexer sessions (`cache_multiplexer = true`)
  - Ctrl+X prompts name your active multiplexer
- **v2.37.0**:
  - Custom session sources via `[[source]]` blocks in `sesh.toml`
  - Update notices in picker/version (automatically disabled on Nix installations)
  - `tmuxinator` converted into a built-in source
  - Validation for `default_sources` and config error improvements
  - Fix for quoted links in `sesh url`
- **v2.36.0**:
  - `--kill-current` (`-k`) to kill and replace session on switch
  - `sesh kill <name>` to kill active multiplexer sessions
  - Multi-host and window support for Rex
  - Quick number jumps (`1`-`9`) and bare domain detection in `sesh url`
  - Preserved dots in tmux 3.7+ session names
- **v2.35.0**:
  - Multiplexer abstraction with support for Herdr and Rex backends alongside tmux
  - `sesh url` command to open links found in the current pane
  - Jujutsu (`.jj`) workspace support
  - Worktree enhancements (GitLab/forge support, clipboard connection, run commands in new window)
  - `--background` creation flag for headless/scripted usage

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600090
base-commit: 6f96c93f0c6b2c48432665d70b47e58fb448d807
