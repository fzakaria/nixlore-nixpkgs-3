From: "geraldolsribeiro" <geraldolsribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] microci: init at 0.60.0
Date: Tue, 22 Dec 2026 14:17:43 +0000
Message-ID: <605992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605992
X-GitHub-Login: geraldolsribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222141743.OJz9kDGWBOoDZblo8fiI6Lzl1M05n4_qUMcdKrhXCrs@z>

Add microCI, a YAML-to-Bash CI/CD pipeline generator. It parses `.microCI.yml`
pipelines and emits portable Bash scripts that can run locally, in CI, or in
air-gapped environments.

Homepage: https://microci.dev
Release: https://github.com/geraldolsribeiro/microCI/releases/tag/v0.60.0

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of the binary: `microCI --version` reports `v0.60.0`.
  - [ ] Ran `nixpkgs-review` to completion; evaluation succeeded, but the build exceeded the available review timeout.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [ ] [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

The package provides runtime command-line dependencies through its wrapper.
Docker remains an external runtime requirement; this package does not provide a
Docker daemon.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/605992
base-commit: 58246e0a84dcc5cb9ade6d99464899a23926107f
