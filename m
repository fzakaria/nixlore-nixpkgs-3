From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.agent-shell-py: init at 0.6.0
Date: Thu, 19 Nov 2026 17:31:03 +0000
Message-ID: <590529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590529
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119173103._RHCOIxArTNclmuAZ8SFZE07CakfpJNA6fD4wBBC3Pk@z>

Adds `agent-shell-py`, a library for driving CLI coding agents headlessly. One adaptor per agent, execution hosts that start a command and collect its output, plus optional tmux and terminal-window transports.

No runtime deps, no console scripts, so it's wired into `python-packages.nix` instead of `pkgs/by-name`.

Homepage: <https://github.com/scottrbk/agent-shell>
Changelog: <https://github.com/scottrbk/agent-shell/releases/tag/v0.6.0>

## Testing
```
$ nix-build -A python313Packages.agent-shell-py
...
$ nix-build -A python314Packages.agent-shell-py
...
$ nix-build -A python3Packages.agent-shell-py.passthru.tests.terminal-window
...
```
Python 3.13 and 3.14 both: 1311 pass, 2 skip. The passthru test is 28 pass.

The suite skips the PID namespace tests when `unshare` and `pkill` aren't on PATH, which inside the sandbox means always. That's why they're check inputs.

I also drove it against the built output, installed with `python.withPackages`, with `tmux` and `unshare` on PATH. Subprocess host: a command that writes stdout, writes stderr and exits 3, and the handle gave me all three. tmux host: ran in a real session. PID namespace policy: ran in a fresh namespace, exit 0.

## Notes for reviewers

Upstream declares `Requires-Python: >=3.12`, and nixpkgs does not enforce that metadata, so the package is disabled below 3.12. Without that the attribute exists for 3.11 and a build is attempted there. I built and tested 3.13 and 3.14.

`platforms` is `lib.platforms.unix`, however, I have only built on x86_64-linux only. Should not be an issue as this is just Python stdlib. I did not test on `aarch64-linux`, `aarch64-darwin` platforms, or with other python versions which are not listed.

## AI disclosure

The packaging was originally written with a model's help, opencode-go/deepseek-v4.1-flash and Qwen3.8-Flash-Yamz, based on the nix flake contributed upstream, and I proof-read it and ran the checks below. This update from 0.5.1 to 0.6.0 was assisted by Qwen3.8 Flash Next, which also re-ran nixpkgs-review at the new commit; I checked the version and hash change and the upstream release before pushing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590529`
Commit: `955aadbbc030`

---
### `x86_64-linux`

  ✅ 2 packages built:

- python313Packages.agent-shell-py
- python314Packages.agent-shell-py

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/` (no console scripts).
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Exercised the library API against the built package: subprocess, tmux and PID-namespace execution hosts.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590529
base-commit: c8630af12551647846c9ee0864b24d12c0f76278
