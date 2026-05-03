From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/programs/kopia: init
Date: Sun, 03 May 2026 02:15:53 +0000
Message-ID: <516018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516018
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260503021553.GFyl472enWM5Qcu4M9KVmW6JjZq4jCH6Oy7NOArrvJk@z>

Adds a `programs.kopia` module that installs [kopia](https://github.com/kopia/kopia) and optionally wraps each invocation in a transient systemd service, allowing resource limits to be applied.

Backups can saturate IO and CPU; running them at lower priority keeps the system responsive. The wrapper applies to both CLI invocations and subprocesses spawned by kopia-ui
(`programs.kopia.ui.enable`), which is commonly added to the desktop environment's autostart to let kopia manage its own backup schedule.

Limits are applied via `programs.kopia.systemdProperties` (any `Property=Value` accepted by
`systemd-run --property=`, e.g. `Nice=10`, `IOWeight=50`, `CPUWeight=50`).

To make the wrapper apply to `kopia-ui` too, the module needs to redirect which `kopia` binary it spawns. Previously this path was baked in at build time, so any change would trigger a full electron rebuild. This PR switches `kopia-ui` to read the path from an environment variable instead, letting the module point it at the wrapper without rebuilds.

To verify it's working, launch `kopia-ui` with `systemdProperties` set, then inspect the transient unit: `systemctl --user show -p Nice kopia-<pid>.service` (substituting whichever property you set). You can find the unit name with `systemctl --user list-units 'kopia-*'`.

For backups scheduled by systemd rather than kopia itself, see #494870

Note for reviewers; I am maintainer of `kopia` and `kopia-ui`

cc @nadir-ishiguro

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516018
base-commit: 59f499012e1aaea62669b626e3dff84d0458960e
