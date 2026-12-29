From: "guicybercode" <guicybercode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fishPlugins.pure: fix check phase with fish 4.10
Date: Tue, 29 Dec 2026 16:30:24 +0000
Message-ID: <609002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609002
X-GitHub-Login: guicybercode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fish 4.10 prints `fish_default_mode_prompt` without the trailing space, but `tests/_pure_prompt_vimode.test.fish` from pure 4.19.4 still expects `'[N] '`, so the check phase fails since the fish bump (issue #607789).

Upstream master still carries the old expectation and v4.19.5 does not touch the test, so adjust the expectation in `postPatch`.

Verification:

- `nix-build -A fishPlugins.pure`: before 328 pass / 2 fail, after 329 pass / 1 fail
- running only `tests/_pure_prompt_vimode.test.fish` (with the check phase limited to that file): 2 pass / 1 fail before, 3 pass / 0 fail after
- the remaining local failure is `_pure_is_inside_container: true for Github Action on Ubuntu`: this host has `/proc/1/cgroup` = `0::/init.scope` and is not detected as a container, while the test asserts the function succeeds. It passes on Hydra (the log in the issue shows 1 failure before the fix)
- `nixfmt --check` clean

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609002
base-commit: 308795dc1cdb5bd9d4c5cb155dd6ea0cda5908a2
