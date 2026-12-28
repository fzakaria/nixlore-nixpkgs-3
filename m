From: "kylekanderson" <kylekanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] yerd: init at 2.1.2, nixos/yerd: init module
Date: Mon, 28 Dec 2026 18:15:37 +0000
Message-ID: <608596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608596
X-GitHub-Login: kylekanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Yerd](https://yerd.app) is a local PHP development environment. It gives each project a `.test` domain with trusted HTTPS and its own PHP version, and runs native processes instead of containers.

This adds the `yerd` package, a `programs.yerd` module and a NixOS test. It is adapted from my flake, https://github.com/kylekanderson/yerd-nixos, which I run on my own machine.

On other distros, `sudo yerd elevate` sets up the CA, DNS and ports by writing to `/etc` and to the Yerd binary. That can't work on NixOS, so the module provides those settings instead. Yerd accepts them since 2.1.2 (forjedio/yerd#396).

Enabling the module affects the whole system:

- `net.ipv4.ip_unprivileged_port_start` is set to 80, so any user can bind ports from 80 up. The daemon runs as the user and needs 80 and 443.
- `systemd-resolved` is enabled and sends `.test` lookups to Yerd.
- `nix-ld` is enabled, because Yerd downloads prebuilt PHP, Node.js and database binaries.
- `~/.local/share/yerd/bin` is added to every user's `PATH`.

Seven upstream tests are skipped because they run programs from `/usr/bin` or `/bin`, which the sandbox doesn't have.

Test: `nix-build -A nixosTests.yerd`

### LLM disclosure

I used Claude Code to write the package, module and test.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608596
base-commit: 4a5f1d0d399b6cfaeb069f72c7dfb5afb283093a
