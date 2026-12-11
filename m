From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] glib-networking: fix several CVEs
Date: Fri, 11 Dec 2026 21:40:24 +0000
Message-ID: <601036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601036
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211214024.-bcJkKXycWZfTgvjDuK43xFXQiejDG4WiLZj0OkBCzI@z>

This fixes the following security issues:

CVE-2026-10028
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/231

CVE-2026-103963
Closes https://github.com/NixOS/nixpkgs/issues/581362
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/234

CVE-2026-113622
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/238

CVE-2026-113623
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/239

CVE-2026-113624
https://gitlab.gnome.org/GNOME/glib-networking/-/work_items/236

Not backporting the fixes from >=2.90 for security issues with the openssl backend because we do not enable that.

This includes:

CVE-2025-60018
CVE-2026-2574 (https://github.com/NixOS/nixpkgs/issues/600885)
CVE-2026-112963

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux — `glib-networking`, `gnome-calculator`
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601036
base-commit: 59bd6421c7a125750fd61f476f1fd1b8574bb0b0
