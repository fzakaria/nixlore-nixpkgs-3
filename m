From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Tue, 29 Dec 2026 23:07:28 +0000
Message-ID: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229230728.YLvu495NRJ8yr80zLL23uFa5W1pC-JyC2uPewiqzMNM@z>

#588573 (release.nix: clean up channel blockers and add reasons) removed devenv, which later got broken in #606560 (Build failure: devenv) and fixed in #607650 (devenv: fix build).

I am going to fix this package if it breaks, please don't remove it from release and many many people depend on it.

Assisted-by: Codex (GPT-6)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (`nix-build pkgs/top-level/release.nix -A tested`)
- Tested, as applicable:
  - [x] `nixfmt --check pkgs/top-level/release.nix`
  - [x] `nix-instantiate --eval --strict --json pkgs/top-level/release.nix -A tested.constituents`
  - [x] `nix-instantiate --eval --strict --json nixos/release-combined.nix -A nixpkgs.tested.constituents`
  - [x] `cachix --version` (`1.15.0`), `devenv version` (`2.5.0`) on `x86_64-linux`

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609195
base-commit: 3c7269ed8b2e7ac4587640ffd38fc3038c63cd19
