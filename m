From: "iangetz" <iangetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linode-cli: fix update script
Date: Sun, 20 Dec 2026 20:04:00 +0000
Message-ID: <605182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605182
X-GitHub-Login: iangetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linode-cli version is not currently updating

The spec URL (linode.com/docs/api/openapi.yaml) is no longer available,
so the version lookup gets an empty result and the script aborts.

The script also edits ./default.nix but the package is defined in
package.nix. And it hashes the GitHub tag tarball when fetchPypi needs
the PyPI sdist hash.

The fix reads the version from PyPI, hashes the sdist, and writes to
package.nix. The spec step is removed because the linode.com spec URL
is no longer available and newer specs are openapi.json.

A follow-up PR will be submitted to update the versions and restore
spec handling.

The code changes from this PR were prepared with AI assistance from
OpenCode, using Claude Haiku 5.5.

## Things done

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] Package tests at `passthru.tests`.
  - [ ] NixOS tests in nixos/tests.
  - [ ] Tests in lib/tests or pkgs/test.
  - [x] 'nix-shell maintainers/scripts/update.nix --argstr package linode-cli --arg skip-prompt true' exited with code 0. A test run updated package.nix to 5.72.0 with hash sha256-+tRobdifpCKLHBgiuH53i1dX7puPjMd7EvuXklXOHiA=.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605182
base-commit: 17d9b6513af08fe9e29f0a4a23af4ff9dac7d75b
