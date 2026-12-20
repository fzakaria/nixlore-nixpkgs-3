From: "plaflamme" <plaflamme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libretro.armsx2: init at 3.0.4
Date: Sun, 20 Dec 2026 07:33:43 +0000
Message-ID: <604965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604965
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220073343.RXoDoDZi3giRH-h6qWo3qa4GslF67ZBULxv7IG2SJgQ@z>

Adds the `libretro.armsx2` core at version `3.0.4` ([ARMSX2](https://github.com/ARMSX2/ARMSX2)), an ARM64 fork of PCSX2 with native ARM64 recompilers and Vulkan hardware rendering.

- Overrides `mkLibretroCore` with `llvmPackages.stdenv` because ARMSX2's ARM64 code requires Clang for `__attribute__((preserve_most))`.
- Restricted to `aarch64-linux`.

**AI disclosure:** An AI coding assistant was used to help author and debug the package expression; all changes were reviewed, built, and tested by me on `aarch64-linux`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604965
base-commit: cf6fb31715228b7ff71a4d79913a8518ee67e695
