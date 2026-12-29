From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/k3s: preserve string types in YAML manifests
Date: Tue, 29 Dec 2026 14:20:11 +0000
Message-ID: <608946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608946
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #605571
Refs #549974

> код я писав сам, тестував використовуючи АІ
>
> I wrote the code myself and used AI for testing.

Automation disclosure (research, initial implementation suggestions, testing, test-result formatting and translation): OpenAI Codex (GPT-6).

### Test results

| Platform | Version | K3s auto-deploy | K3s configuration | RKE2 auto-deploy | RKE2 configuration |
| --- | --- | --- | --- | --- | --- |
| x86_64-linux | 1.35.12 | PASS | PASS | PASS | PASS |
| x86_64-linux | 1.36.8 | PASS | PASS | PASS | PASS |
| x86_64-linux | 1.37.4 | PASS | PASS | PASS | PASS |

| aarch64-linux (1.35, 1.36, 1.37) | Result |
| --- | --- |
| Generated K3s YAML and RKE2 JSON manifests, including extraDeploy (byte-identical to x86_64) | PASS |
| Native K3s API, K3s YAML (direct and extraDeploy) | 6/6 PASS |
| Native K3s API, RKE2 JSON inputs (direct and extraDeploy) | 6/6 PASS |
| Native K3s API, original YAML rejection and corrected YAML acceptance | 3/3 PASS |
| Full nested NixOS ARM64 VM tests | Incomplete (guest boot/service startup) |
```sh
nix-build --no-out-link -A nixosTests.k3s.auto-deploy.k3s_1_36
nix-build --no-out-link -A nixosTests.k3s.configuration.k3s_1_36
nix-build --no-out-link -A nixosTests.rke2.auto-deploy.rke2_1_36
nix-build --no-out-link -A nixosTests.rke2.configuration.rke2_1_36
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608946
base-commit: b35872d6b4bfdb0c066a63d8e6a9d34915f0fb29
