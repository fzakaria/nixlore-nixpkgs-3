From: "Sha1rholder" <Sha1rholder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deepseek-harness-desktop: init at 0.4.0-rc.1
Date: Mon, 28 Dec 2026 19:22:36 +0000
Message-ID: <608622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608622
X-GitHub-Login: Sha1rholder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228192236.yEFGZ6VjQIBX8SewheclNmu1nXbQIisz6Up--A7s5MA@z>

https://www.deepseek.com/harness/

Added official Deepseek Harness Desktop for Linux as `deepseek-harness-desktop`.

## Temporary workarounds

[Persistent terminal (#1913)](https://github.com/deepseek-ai/deepseek-harness/discussions/1913): The package replaces the hard-coded `/bin/bash` path in the persistent terminal with Bash from the Nix store.

[Default workspace on minimal Linux installations (#16218)](https://github.com/deepseek-ai/deepseek-harness/discussions/16218): The package supplies `xdg-user-dir` and falls back to `~/Documents` only when `user-dirs.dirs` is absent. Remove the `documentsDirectory` helper and the workspace controller patch once the packaged upstream release handles this case.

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
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Known Issues

On NixOS 26.11, DeepSeek Harness Desktop starts with the default user namespace settings. If the process cannot create an unprivileged user namespace and Electron cannot use a SUID sandbox helper, it exits before opening a window. I reproduced this with Bubblewrap's `--disable-userns` option.

The upstream AppImage launcher falls back to `--no-sandbox` when its namespace check fails. This package keeps Electron's sandbox enabled. See [nixpkgs#97682](https://github.com/NixOS/nixpkgs/issues/97682) for similar reports from other Electron apps.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608622
base-commit: 9fc68dab7a094356bf445d39fc1b31722fc79aed
