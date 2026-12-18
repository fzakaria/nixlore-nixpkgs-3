From: "Gernomaly" <Gernomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] schildi-revenge: 26.10.26 -> 26.11.22
Date: Fri, 18 Dec 2026 15:29:42 +0000
Message-ID: <604259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604259
X-GitHub-Login: Gernomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218152942.dyMOmagAXXRzE2kLXG2beMJjftaFgDlqr1tQ1swbiQ4@z>

This is a critical security patch.
The fixed Vulnerabilities:
https://github.com/matrix-org/matrix-rust-sdk/security/advisories/GHSA-f7mj-mq4w-h54w
https://github.com/matrix-org/matrix-rust-sdk/security/advisories/GHSA-88h7-52fr-r3r8
https://github.com/matrix-org/matrix-rust-sdk/security/advisories/GHSA-5wm5-prvm-whmh
https://github.com/matrix-org/matrix-rust-sdk/security/advisories/GHSA-847h-2gmw-xp5h
https://github.com/matrix-org/matrix-rust-sdk/security/advisories/GHSA-45gv-27rj-p9hg
https://github.com/matrix-org/matrix-rust-sdk/security/advisories/GHSA-pmx6-3xfv-mh87

Regular Package Changelog, including features:
https://github.com/SchildiChat/schildi-revenge/releases/tag/v26.12.18
https://github.com/SchildiChat/schildi-revenge/releases/tag/v26.11.22

## Things done

Due to skipping 26.11.22 in nixpkgs the relevant things done for it:

Update to 26.11.22 and rework package to deal with the fact that it now contains 2 rust
subpackages that require separate cargo lockfiles.
This is not compatible with the regular update-script, and we still
need to write a new one to replace it
1. update the source
2. update matrix-rust-sdk and matrix-rust-rtc lockfiles
3. update gradle cache

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604259
base-commit: d01072898fae3fb63f98cad35d79288cd9273938
