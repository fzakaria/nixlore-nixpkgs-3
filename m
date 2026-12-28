From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] container: 1.5.0 -> 1.8.0
Date: Mon, 28 Dec 2026 13:10:44 +0000
Message-ID: <608473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608473
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `container` from 1.5.0 to 1.8.0, still built from source.

Changelogs: [1.6.0](https://github.com/apple/container/releases/tag/1.6.0), [1.6.1](https://github.com/apple/container/releases/tag/1.6.1), [1.7.1](https://github.com/apple/container/releases/tag/1.7.1), [1.8.0](https://github.com/apple/container/releases/tag/1.8.0). 1.6.0 and 1.8.0 contain security fixes, including digest verification for pulled images and several EXT4 parsing bugs.

This builds on #581500, which stops at 1.6.1. I kept its plugin layout, credited its author in the commit, and added the two plugins introduced since: `container-core-clusters` and `cluster-hoststore`.

Known limitations:

- `cluster-shim` is not included. It is a static Linux binary that upstream builds inside a container. Only `container cluster create --shared-image-store` needs it, and that command stops with a clear error without it. It is the only file under `libexec` missing compared with Apple's signed package.
- #581500 reports that pushing to a registry after `container registry login` hangs with ad-hoc signatures. I have not tested that with 1.8.0.

Tested on macOS 27.3 with a separate `--app-root`: `container system start`, running an Alpine container with working DNS, `container build` and running the result, `container cluster ls` and `container machine ls`. I did not create a cluster or a machine.

AI disclosure: this change and description were prepared with an LLM-based coding agent, which also ran the build and tests. I reviewed the diff.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608473
base-commit: 9d95f32d8b54947c45ff7607a07f986dada08c0c
