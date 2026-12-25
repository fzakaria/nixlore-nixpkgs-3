From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] python3Packages: update hugging-face ecosystem
Date: Fri, 25 Dec 2026 17:39:02 +0000
Message-ID: <607317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225173902.NYiwL3hBbvD6txUHc88m1MRntbPKwtXJeDZ-_2MyOpg@z>

- **python3Packages: add huggingface compatibility aliases**
- **python3Packages.hf-xet: 1.8.0 -> 1.8.2** ([Diff](https://github.com/huggingface/xet-core/compare/v1.8.0...v1.8.2), [Changelog](https://github.com/huggingface/xet-core/releases/tag/v1.8.2))
- **python3Packages.kernels: 0.17.2 -> 0.19.3** ([Diff](https://github.com/huggingface/kernels/compare/v0.17.2...v0.19.3), [Changelog](https://github.com/huggingface/kernels/releases/tag/v0.19.3))
- **python3Packages.tokenizers: 0.23.3 -> 1.0.1** ([Diff](https://github.com/huggingface/tokenizers/compare/v0.23.3...v1.0.1), [Changelog](https://github.com/huggingface/tokenizers/releases/tag/v1.0.1))
- **python3Packages.transformers: 5.22.1 -> 5.27.1** ([Diff](https://github.com/huggingface/transformers/compare/v5.22.1...v5.27.1), [Changelog](https://github.com/huggingface/transformers/releases/tag/v5.27.1))
- **python3Packages.datasets: 5.1.0 -> 5.2.0** ([Diff](https://github.com/huggingface/datasets/compare/5.1.0...5.2.0), [Changelog](https://github.com/huggingface/datasets/releases/tag/5.2.0))
- **python3Packages.diffusers: 0.42.1 -> 0.43.0** ([Diff](https://github.com/huggingface/diffusers/compare/v0.42.1...v0.43.0), [Changelog](https://github.com/huggingface/diffusers/releases/tag/v0.43.0))
- **python3Packages.accelerate: 1.14.0 -> 1.16.0** ([Diff](https://github.com/huggingface/accelerate/compare/v1.14.0...v1.16.0), [Changelog](https://github.com/huggingface/accelerate/releases/tag/v1.16.0))
- **python3Packages.peft: 0.18.1 -> 0.22.0** ([Diff](https://github.com/huggingface/peft/compare/v0.18.1...v0.22.0), [Changelog](https://github.com/huggingface/peft/releases/tag/v0.22.0))
- **python3Packages.sentence-transformers: 6.2.0 -> 6.3.0** ([Diff](https://github.com/huggingface/sentence-transformers/compare/v6.2.0...v6.3.0), [Changelog](https://github.com/huggingface/sentence-transformers/releases/tag/v6.3.0))
- **python3Packages.smolagents: 1.26.0 -> 1.26.2** ([Diff](https://github.com/huggingface/smolagents/compare/v1.26.0...v1.26.2), [Changelog](https://github.com/huggingface/smolagents/releases/tag/v1.26.2))
- **python3Packages.lerobot: 0.7.0 -> 0.7.1** ([Diff](https://github.com/huggingface/lerobot/compare/v0.7.0...v0.7.1), [Changelog](https://github.com/huggingface/lerobot/releases/tag/v0.7.1))
- **python3Packages.trl: 1.18.2 -> 1.20.0** ([Diff](https://github.com/huggingface/trl/compare/v1.18.2...v1.20.0), [Changelog](https://github.com/huggingface/trl/releases/tag/v1.20.0))
- **datatrove: 0.2.0 -> 0.11.0** ([Diff](https://github.com/huggingface/datatrove/compare/v0.2.0...v0.11.0), [Changelog](https://github.com/huggingface/datatrove/releases/tag/v0.11.0))
- **python3Packages: migrate legacy consumers to tokenizers_0**
- **python3Packages.vllm: fix compatibility with transformers 5.27**
- **frigate: fix compatibility with tokenizers 1.x**
- **python3Packages: fix tokenizers alias spacing**

This PR was prepared with the assistance of OpenCode (mistral-5-flash).

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607317
base-commit: 2b0f35b36fbc4303cab378b55a71b155a61be934
