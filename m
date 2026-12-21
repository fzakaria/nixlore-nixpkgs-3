From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] cloud-hypervisor: fix GHSA-v7p5-939x-236r (CVE-2026-149223)
Date: Mon, 21 Dec 2026 05:41:17 +0000
Message-ID: <605351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605351
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221054117.lPoSzYIKNAIDzigeieVJRBDYmuzFOMESrqiRvex9exc@z>

Backports the minimal fix from upstream commit `5b8ecd4eeb30369015955604fbf2f1959b83a2d0` to `release-26.05` to fix **GHSA-v7p5-939x-236r** (**CVE-2026-149223**), which currently breaks evaluation of `cloud-hypervisor` (and NixOS configs using `libvirtd`/`virtchd`) on `release-26.05` after #603035.

- Adds a 1-line patch rejecting host cluster offset `0` in `QcowState::is_refcount_addressable_cluster_offset` on top of `53.1`.
- Removes `knownVulnerabilities` entry for `GHSA-v7p5-939x-236r`.

Upstream fix: https://github.com/cloud-hypervisor/cloud-hypervisor/commit/5b8ecd4eeb30369015955604fbf2f1959b83a2d0

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (`cloud-hypervisor --version` -> `v53.1.0`, `versionCheckPhase` passed)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605351
base-commit: d2459b10f99a84d4807eb2be29a0bb2ff2330323
