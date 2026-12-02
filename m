From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hostapd: 2.12 -> 2.12.2
Date: Wed, 02 Dec 2026 10:05:33 +0000
Message-ID: <596531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596531
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202100533.epgG1C1bkO872wB9i_gGFD0M_95Yl-2c6pY-iGVLohM@z>

- [Hostap 2.12.2 release announcement](https://lists.infradead.org/pipermail/hostap/2026-December/046256.html)

This PR updates only hostapd from 2.12 to 2.12.2. wpa_supplicant is already at 2.12.2 on master, and the existing hostapd patch set is left unchanged.

The package builds successfully on x86_64-linux; `hostapd -v` reports version 2.12.2. Nine NixOS test derivations were run in isolated VMs: five passed on the first attempt and eight passed including retries. The remaining bssidGuard failure is also reproducible on unchanged master with hostapd 2.12; its test correction is being handled separately. The currently green public CI result belongs to the earlier hostapd 2.12.1 commit.

Assisted-by: OpenAI Codex (GPT-6.2 Sol)  
Scope: Nix packaging, local smoke-test scripts, PR preparation.  
Assisted-by: OpenAI Codex (GPT-6)  
Scope: 2.12.2 build, VM tests, diagnosis, and revision preparation.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596531
base-commit: 83592cbd986d96560a6307c08fc6a9bdc91ec0f8
