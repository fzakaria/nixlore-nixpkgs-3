From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libical: 3.0.20 -> 4.0.9
Date: Tue, 22 Dec 2026 20:06:13 +0000
Message-ID: <606100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606100
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222200613.0V0f5h1aJKvyj37JMy6SbDgKMmc8jG7Q8n7le_fFpnk@z>

changelog: https://github.com/libical/libical/raw/v4.0.9/CHANGELOG.md
diff: https://github.com/libical/libical/compare/v3.0.20...v4.0.9

Reapplies #527664. Now that some time has passed most packages work with libical 4.0.0+. This release also includes [multiple](https://app.opencve.io/cve/CVE-2026-88383) [security](https://app.opencve.io/cve/CVE-2026-136199) [fixes](https://app.opencve.io/cve/CVE-2026-111269). This still breaks a few dependencies so I also added `libical_3`. Packages that don't work with the update won't be broken. Since some upstream packages have already communicated that the migration to libical 4.0.0+ will take some time, it's recommended that distributions should keep a version 3 around.

## Incompatible packages

Tracking list on which packages will need work after this PR to be compatible with version 4. They use version 3 to prevent them from breaking for now.

- [ ] `almanah` https://github.com/NixOS/nixpkgs/pull/606285
- [ ] `balsa` https://gitlab.gnome.org/GNOME/balsa/-/tree/libical-4
- [ ] `cyrus-imapd` https://github.com/cyrusimap/cyrus-imapd/issues/6738 (won't make it into 3.12)
- [ ] `gnome-calendar` https://gitlab.gnome.org/GNOME/gnome-calendar/-/merge_requests/763
- [x] `gnome-panel` https://github.com/NixOS/nixpkgs/pull/606100/changes/40d8ab686cd6d88198e49399b432e4f1410dae59
- [ ] `openpbs` https://github.com/openpbs/openpbs/issues/2719
- [x] `obexd` https://github.com/NixOS/nixpkgs/pull/606360
- [ ] `osmo` https://sourceforge.net/p/osmo-pim/osmo/merge-requests/5/
- [ ] `postgresqlPackages.pg-gvm` https://github.com/greenbone/pg-gvm/issues/136

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606100
base-commit: c7c5be755be866b50c105274df9ed79996f1f244
