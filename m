From: "NikoPit" <NikoPit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mistral-vibe-desktop: init at 1.13.0
Date: Sat, 19 Dec 2026 05:36:04 +0000
Message-ID: <604527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604527
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219053604.8oNS1e9eQW1ciWFJbGtlT2JcckXCZ4g8r9dvotEoC1U@z>

Adds [Vibe Desktop](https://mistral.ai/products/vibe/), the desktop app of Mistral Vibe: an Electron application that runs Vibe coding sessions locally or in a cloud sandbox.

Upstream publishes an `x86_64-linux` deb and an `aarch64-darwin` zip of `Vibe.app`. Both are fetched from Electron's public GCS bucket (`storage.googleapis.com/mistralai-ci-desktop-app`), because the download page on `chat.mistral.ai` is behind a bot challenge that the sandbox cannot pass. `update.sh` reads the bucket's `latest-{mac,linux}.yml` feed to find the current release.

The package is unfree and binary-only.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. The change was drafted with Mistral Vibe CLI and reviewed by me before submission.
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

Test notes: `aarch64-darwin` builds and the bundle keeps its symlinks and code signature, but the GUI was not launched. `x86_64-linux` evaluates; its install phase (deb extraction, `patchelf` interpreter and RUNPATH, desktop entry rewrite) was replayed by hand, since no `x86_64-linux` builder was available.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604527
base-commit: 4af96c9b2b2a207e7c87df93e96ab985267978fc
