From: "crschnick" <crschnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xpipe: 24.13 -> 25.0
Date: Sun, 13 Dec 2026 04:48:57 +0000
Message-ID: <601676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601676
X-GitHub-Login: crschnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213044857.Wx9DzWNgqKFB5xwB6aHYYV3gBzOf4TAT8WAmQPNVAn0@z>

Adjust the xpipe package to the changes made in v25: https://github.com/xpipe-io/xpipe/releases/tag/25.0

The nixpkgs package in here has not seen many of the changes made to the official derivation over the last updates. The base source is https://github.com/xpipe-io/nixpkg/commit/92197e75c9e6241e12acc84684791c5261faf6bf, but without the changes made to support aarch64 and darwin.

Updated xpipe from 24.13 to 25.0 and switched the download from fetchzip to fetchurl. I checked the new hash against the release tarball. Added dontConfigure and dontBuild. Removed socat and a duplicate libx11, and added xdg-utils and hicolor-icon-theme. The wrappers now only put fontconfig, gtk3 and udev on LD_LIBRARY_PATH, and add util-linux and xdg-utils to PATH and XPIPE_EXTRA_PATH. The desktop entry now handles xpipe, ssh, sftp and s3 links. Replaced the deprecated --replace with --replace-fail.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601676
base-commit: 5ba3ffc2b75f7fcc4a31b0ef563fe08363bf3cd3
