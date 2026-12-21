From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linkerd: 2.14.9 -> 2.20
Date: Mon, 21 Dec 2026 15:07:27 +0000
Message-ID: <605576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605576
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221150727.ZRQwL45SRgnF0fEWRfP0Zj-RurRUwcdz1WqCJDCsSBE@z>

Resolves #605416
Fix: https://nixpkgs-update-logs.nixos.org/linkerd/2026-12-15.log
Changelog: https://linkerd.io/releases/
Diff: https://github.com/linkerd/linkerd2/compare/stable-2.14.9...version-2.20

Local verification on `aarch64-darwin`:
- `./result/bin/linkerd version --client`: `Client version: version-2.20`
- `nix-shell maintainers/scripts/update.nix --argstr package linkerd --argstr skip-prompt true`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform ([nixpkgs-review-gha](https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/50831358315)):
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605576
base-commit: b7fab90695cb7ca742787284b05345c3d627b51e
