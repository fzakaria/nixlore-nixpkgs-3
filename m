From: "janvhs" <janvhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Fix GNOME Initial Setup
Date: Fri, 30 Oct 2026 19:09:11 +0000
Message-ID: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030190911.iTmaRnSXWkqMIV8UEPE_0d4Og7zgTdvAb2M82kQ-Z18@z>

GNOME Initial Setup is enabled by default in the gnome module, but it was not working.
This PR allows GNOME Initial Setup to start, so the user can use it for first time imperative setup.

In the gdm nixos module, a systemd tmpfiles entry prevented gnome-initial-setup from executing.
This prevention is now gated behind a version check to ensure systems with a system version before 27.05 and no users are not suddenly getting a first boot popup.

Upstream changes in GDM are necessary, so the gnome-initial-setup.session file form the gnome-initial-setup derivation can be found by gdm. Without this change gdm is unable to start it.

The configuration of the setup wizard can now be dynamically created and will now be sourced from `/etc/gnome-initial-setup/vendor.conf`. Which pages are skipped depends on the users NixOS configuration. Forcing user creation with mutable users disabled causes an unrecoverable error and is undesirable. Therefore, an evaluation assertion prevents this scenario. This assertion does not apply to systems before 27.05, since gnome-initial-setup is prevented from running at all. For systems older than 27.05, the default value of the now removed vendor.conf is kept.

For more information on the individual changes, have a look at the commit messages. i tried to go into detail there and document why I made a change.

~My GDM upstream MR for the patch: https://gitlab.gnome.org/GNOME/gdm/-/merge_requests/417~
**EDIT:** The patch is merged upstream

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581083
base-commit: 87cf3eef1f9d85041ef17a2918c95b2564493696
