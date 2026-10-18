From: "wangl-cc" <wangl-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Sun, 18 Oct 2026 21:40:19 +0000
Message-ID: <575756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756
X-GitHub-Login: wangl-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018214019.GjwQQr6G3yi5tvj0wfS2gykMAewjqXZ3LgMKhcag4os@z>

Update [MAA to 6.23.4](https://github.com/MaaAssistantArknights/MaaAssistantArknights/releases/tag/v6.23.4), with the matching MaaUtils revision and FastDeploy revision from MaaDeps v2.15.1.

Remove downstream fixes now included upstream: the missing `<unordered_map>` include ([#18750](https://github.com/MaaAssistantArknights/MaaAssistantArknights/pull/18750)), MaaCore CoreML platform detection ([#18833](https://github.com/MaaAssistantArknights/MaaAssistantArknights/pull/18833)), MaaUtils Boost.Process v1 selection, and FastDeploy libc++ and installed-header fixes. Retain the system-dependency adaptation and remaining FastDeploy-specific fixes.

[`maa-cli` · `__darwinAllowLocalNetworking = true;`](https://github.com/NixOS/nixpkgs/pull/575756#pullrequestreview-6332207360)

Validation of 6.23.4:
- aarch64-darwin: MaaCore and FastDeploy builds pass without sandboxing. Core version, resource loading, and assistant creation/destruction checks pass.
- Targeted `nixpkgs-review` passes for `maa-assistant-arknights` and `maa-cli` on aarch64-darwin. The downstream CLI passes 314 unit tests and 3 integration tests (25 ignored); packaged version/help checks pass and report MaaCore 6.23.4.
- x86_64-linux, aarch64-linux and x86_64-linux CUDA configurations were evaluated but not built.
- The update script fetched the release and MaaUtils hashes successfully; nixfmt and `git diff --check` pass.

### AI assistance

OpenAI Codex (GPT-6, GPT-6.3-Astra) assisted with the package update, patch cleanup and validation described above.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575756
base-commit: 0f5d4118dc6e2f5c0f94d774e3748699d76bdfae
