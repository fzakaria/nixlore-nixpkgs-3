From: "stevelr" <stevelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] extra-container: 1.0.1 -> 1.1.0 (security fix)
Date: Tue, 15 Dec 2026 03:03:43 +0000
Message-ID: <602616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602616
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215030343.aCmgHboRoh_kvY87tAZbzwu0bCIQhD5Zs_2nd9DbWvs@z>


[Changelog](https://github.com/extra-container/extra-container/blob/v1.1.0/CHANGELOG.md)

## Security

This release fixes a local privilege escalation that affects containers and their hosts. Please add the `security` label.

From 0.5 through 1.0.1, a container with `extra.enableSSH = true` read its authorized root SSH key from the fixed path `/tmp/extra-container-ssh/key.pub` without checking that file's owner. A local user who created that path before the container is started could log in to the container as root over SSH. Unless the container sets `privateUsers`, root in the container is not isolated from the host, and if the uid on the host is trusted (for example,  in group wheel) the user could effectively become root on the host. Containers created with `--ssh` were not affected.

No CVE or GHSA has been assigned.

## Breaking changes

- The `--ssh` key moved from `/tmp/extra-container-ssh` to `$XDG_RUNTIME_DIR/extra-container/ssh`, or to `/run/extra-container/ssh` if `$XDG_RUNTIME_DIR` is not owned by root. Both are root-owned with mode 700.
- `extra.enableSSH = true` fails evaluation unless the environment variable `extraContainerSSHPubKey` has a path to a public key file.

## Other changes in this PR

- The flake pins nixos-26.11 instead of nixos-unstable.
- Improved documentation accuracy and clarity
- Added `e2fsprogs` to the wrapper's PATH. This is needed to provide `chattr` so `nixos-container destroy` can remove /var/empty directories.

## Backport

nixos-26.11 has v1.0.1, which has the security issue described above. I'd like reviewers' opinions on whether to submit a backport PR for 26.11 that requires a breaking change to fix the security issue.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [X] Package update: when the change is major or breaking.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602616
base-commit: fce0511724a56115d1e08a323da944f8b381304e
