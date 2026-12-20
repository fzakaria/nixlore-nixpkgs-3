From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siril: fix python and script paths
Date: Sun, 20 Dec 2026 13:37:43 +0000
Message-ID: <605065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605065
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220133743.S-tIMvgLM7JjHujHb54RPpWzskA7QcfnDQQzWBti6JI@z>

This adds two patches. One is addressing two problems with python: First, during first start of siril a venv is created that refers to a python executable in the nix store, when this becomes outdated the venv no longer works. Now the venv is recreated in this case. The second problem is that numpy and other binary packages when installed via pip in this venv do not properly work, by using `--system-site-packages` during venv creation and allowing extra python packages to be added to the python package passed to siril, these scripts now work.
The second patch addresses the problem of the script path. On first startup when creating the config in the user directory the script path includes the store path of the currently running siril. But this is never updated when the store path changes so the scripts are no longer found when the original store path no longer exists and also reference possibly outdated scripts. The patch automatically updates the nix store path to the currently running siril on startup.

Assisted-by: OpenCode (DeepSeek V4.1 Flash)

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605065`
Commit: `59542372ff691ae686b2b0b5b7b3e1e558c9de6e`

---
### `x86_64-linux`

  ✅ 1 package built:

- siril

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605065
base-commit: 95bbc2f0f77ff15680ae9bc7b59eb482dbea935b
