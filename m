From: "jspiers" <jspiers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] oci-cli: add missing urllib3 dependency
Date: Wed, 16 Dec 2026 21:54:35 +0000
Message-ID: <603423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603423
X-GitHub-Login: jspiers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216215435.uVeuzRbqwMUMF_YYHgoYBtXIDEjVj-XF9M0T5LEcpgQ@z>

The `oci` tool from `oci-cli` package was failing with missing Python library `urllib3`. Not for all invocations of `oci`, but at least for `oci os --help`.

I noticed this was already fixed on the unstable branch as part of a PR which also included a version bump of the tool from 3.82.0 => 3.84.0, but it turns out the `urllib3` library is also needed in 3.82.0 (the version of `oci-cli` in nixpkgs 26.05).

## Things done

Cherry-picked the commit 29f96edb0572c1f90f7124c11b039282ced09120 that fixed this issue in `unstable` branch into the `release-26.05` branch. One line change.


## Checklist

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-darwin
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] [Package tests] at `passthru.tests`. (there weren't any)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603423
base-commit: 5d67bbb77f884d1241d78cc7037efa20762c5294
