From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] korrosync: init module
Date: Sun, 27 Sep 2026 20:34:48 +0000
Message-ID: <567635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567635
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927203448.F027s8YYHF3lKGGuKR3PnLEVmDSo39EDL9rmILFi2G8@z>

Adds a NixOS module (`services.korrosync`) for [`korrosync`](https://github.com/szaffarano/korrosync), a KOReader sync server. Supports address/port configuration, optional built-in TLS via rustls, request rate limiting, extra environment variables, and firewall opening, with systemd sandboxing/hardening applied to the service unit.

Depends on #559612, which adds the `korrosync` package itself and is still open. This PR cherry-picks that package commit so the module can be built and tested standalone; once #559612 merges, this branch will be rebased to drop the duplicate package commit.

The module is adapted from the `module.nix` contributed upstream by [@CrumblyLiquid](https://github.com/CrumblyLiquid) in [szaffarano/korrosync#115](https://github.com/szaffarano/korrosync/pull/115), reworked to fit nixpkgs conventions (`mkPackageOption`, `DynamicUser` instead of a static user/group, etc.). Credited as co-author on the module commit.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567635
base-commit: 094d815fd3b146ec3a6c35c84a251c61d2ba5360
