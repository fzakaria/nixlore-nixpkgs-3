From: "LeoVasanko" <LeoVasanko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.fastapi-vue, fastapi-vue-setup: init at 1.8.1
Date: Tue, 29 Dec 2026 02:55:40 +0000
Message-ID: <608785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608785
X-GitHub-Login: LeoVasanko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastapi-vue 1.8.1 https://pypi.org/project/fastapi-vue/
fastapi-vue-setup 1.8.1 https://pypi.org/project/fastapi-vue-setup/

Adds the FastAPI-Vue framework, which includes runtime support module `fastapi-vue`, used by applications created with accompanying developer tool `fastapi-vue-setup`. These PyPI packages have synchronized version numbering and are both hosted on the same repository. Neither of the packages directly depend on each other, this is a strictly developer/runtime split.

The setup script requires uv and ruff, applied to the target project. To maintain compatibility with user's development environment, we prefer the already installed tools rather than the ones this package bundles as fallback. This avoids e.g. user's own ruff warning on the freshly created project because a different ruff version was used.

I am the author of the framework. It is used in various end user applications, some of which I intend to package for NixOS. Because this is my own work, I've marked myself as a maintainer, pending approval of that of course.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608785
base-commit: 08af76ed2fae78e2e5956c54e4d87b001aed79a5
