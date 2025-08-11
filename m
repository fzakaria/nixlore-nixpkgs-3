From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] toolbox: 0.0.99.3 -> 0.4
Date: Mon, 11 Aug 2025 13:59:20 +0000
Message-ID: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250811135920.xBSkJnlCjF1Gvv6Z8PHJ-bqeLmAzPnNsE0oFDkc9A_k@z>

toolbox: 0.0.99.3 -> 0.4

Fixes https://github.com/NixOS/nixpkgs/issues/243113

Changelogs: [0.1.0](https://github.com/containers/toolbox/releases/tag/0.1.0), [0.1.1](https://github.com/containers/toolbox/releases/tag/0.1.1), [0.1.2](https://github.com/containers/toolbox/releases/tag/0.1.2), [0.2](https://github.com/containers/toolbox/releases/tag/0.2), [0.3](https://github.com/containers/toolbox/releases/tag/0.3), [0.4](https://github.com/containers/toolbox/releases/tag/0.4)

- Second commit: `toolbox: add onny as maintainer`
- `buildInputs = [ shadow ]` (`shadow/subid.h` needed since 0.1; `libsubid` dlopen path patched to the Nix store path in `postPatch`)
- `ldflags`: `-extldflags=-Wl,-z,lazy` (incomplete NVML stub library; same as upstream `src/go-build-wrapper`)
- Completions: generated via `toolbox completion bash|fish|zsh` (static `completion/bash/toolbox` removed upstream)
- `glibc.patch`: updated for current `src/cmd/create.go`
- `fix-cmd-init-cgroup.patch`: `cmd` `init()` must not exit when `/sys/fs/cgroup` is unavailable for `completion`/unit tests (Nix sandbox)

Assisted-by: OpenCode (Muse Ember 1.1 Free)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/432812
base-commit: 29bf0df97035fd5ff0fcb74facafee28efe44155
