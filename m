From: "minuslogp" <minuslogp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] galmuri: init at 2.40.4
Date: Thu, 05 Nov 2026 05:19:00 +0000
Message-ID: <583472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583472
X-GitHub-Login: minuslogp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105051900.EZLW8m1gdvivZxMFLNob-Pdtg4pTz3z-P2WRMcmaJik@z>

Add [Galmuri](https://github.com/quiple/galmuri), a family of pixel fonts inspired by the Nintendo DS. The family includes character coverage for English, Spanish, French, Portuguese, Indonesian, Russian, German, Japanese, Swahili, Hausa, Turkish, Filipino, Korean and Italian, among others. Coverage varies by font variant.

This packages the upstream 2.40.4 release, installing TTF, BDF and WOFF2 files together with the OFL license. TTC collections are omitted because the individual TTF fonts are already installed. Add myself as the package maintainer.

Validation on x86_64-linux:
- `nix-build -A galmuri --option sandbox true`
- `nix-build lib/tests/maintainers.nix --no-out-link`
- Executed `passthru.updateScript` in a separate worktree: no changes at 2.40.4; starting from 2.40.3, it detected 2.40.4 and updated the source hash correctly. The updated package built successfully.
- `nixfmt --check` on both changed files and `git diff --check`
- Fontconfig `fc-scan` recognized all 18 TTF files. Checking `fc-query` language coverage across these files confirmed that each language listed above is covered by at least one variant.
- A Python comparison confirmed that all 18 TTF, 9 BDF and 9 WOFF2 files, plus the license, match the upstream release archive byte for byte.

AI assistance: OpenAI Codex (GPT-6) assisted with the package, commit messages, this description, and validation, including the archive comparison script.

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
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583472
base-commit: 5f8cba4b4fd34903af673a1be28645476e441469
