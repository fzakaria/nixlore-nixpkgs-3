From: "highpon" <highpon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kueuectl: init at 0.21.2
Date: Mon, 28 Dec 2026 15:14:59 +0000
Message-ID: <608532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608532
X-GitHub-Login: highpon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228151459.-fmkD3p4dnPXMln6fB5xa7KfsbGNjCP3WV2cOsqkSVY@z>

Add `kueuectl`, the official CLI (also usable as `kubectl-kueue` plugin) for [Kueue](https://kueue.sigs.k8s.io/docs/reference/kubectl-kueue/), a Kubernetes-native job queueing system, and add `highpon` to `maintainers/maintainer-list.nix`.

- Builds `./cmd/kueuectl` from `kubernetes-sigs/kueue` `v0.21.2` using the vendored Go dependencies (`vendorHash = null`).
- Creates a `kubectl-kueue` symlink to `kueuectl` so it also works as a `kubectl` plugin.
- Installs bash, fish, and zsh shell completions via `installShellCompletion`.

> Note: AI assistance was used during authoring and verification; all changes were reviewed, built, and tested locally.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608532
base-commit: c401d9ada6526f06ceced63fc36d415e2357deef
