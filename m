From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] switch-to-configuration-ng: switch user units after system units
Date: Mon, 14 Dec 2026 06:12:46 +0000
Message-ID: <602204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602204
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214061246.4ZefJGHG8xV29xuF6ypm8Xrh2398zW48OyWY4LR6OFU@z>

User units were switched before the system units were restarted and started. Starting the active system targets runs `suid-sgid-wrappers.service` again, which replaces `/run/wrappers`. So a user unit that runs a program from `/run/wrappers` got the wrapper of the old generation, or failed if the wrapper was new.

Switch user units after the system units are reloaded, restarted and started.

Fixes [#597643](https://github.com/NixOS/nixpkgs/issues/597643). A restarted `gamemoded` kept the old `cpugovctl` and `procsysctl` paths, so polkit asked for a password.

Assisted-By: Claude Code Opus 5.5

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
```bash
$ nix-build -A switch-to-configuration-ng
/nix/store/y1r4lrgzd0kj02g6rpvyz1vypcaapdgg-switch-to-configuration-0.1.0
```
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
$ ./result/bin/switch-to-configuration
Usage: switch-to-configuration [check|switch|boot|test|dry-activate]
check:        run pre-switch checks and exit
switch:       make the configuration the boot default and activate now
boot:         make the configuration the boot default
test:         activate the configuration, but don't make it the boot default
dry-activate: show what would be done if this configuration were activated
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
$ nix run nixpkgs#nixpkgs-review -- pr 602204 --no-shell --print-result

================================================================================
PR #602204: switch-to-configuration-ng: switch user units after system units
================================================================================
Author: 81reap
Branch: 81reap:switch-to-configuration-ng/user-units-after-system -> NixOS:master
State: open
Status: Draft

[...]

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/602204
--------- Report for 'x86_64-linux' ---------
2 packages blacklisted:
nixos-install-tools tests.nixos-functions.nixos-test

1 package built:
switch-to-configuration-ng

Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-602204-1/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602204`
Commit: `bfc5fc50ca1ed01da2eae1c5537a009fe23a1a2b`

---
### `x86_64-linux`
<details>
  <summary>⏩ 2 packages blacklisted:</summary>
  <ul>
    <li>nixos-install-tools</li>
    <li>tests.nixos-functions.nixos-test</li>
  </ul>
</details>
<details>
  <summary>✅ 1 package built:</summary>
  <ul>
    <li>switch-to-configuration-ng</li>
  </ul>
</details>


$ git worktree remove -f /home/reap/.cache/nixpkgs-review/pr-602204-1/nixpkgs
```
  - [x] [Package tests] at `passthru.tests`.
```bash
$ nix-build -A switch-to-configuration-ng.tests --no-out-link
/nix/store/bzn2cr4a5lygq5f5lrm7yxhfma16p2p6-vm-test-run-stc-template-dropin
/nix/store/49ygj1cp6pxgfdywh771saan14zf44w5-vm-test-run-switch-test-services
/nix/store/2f38kja1jz6kk71b0fhvwq0shpdfafha-vm-test-run-switch-test-basics
/nix/store/bx4kj1d279wib3bgibh5j489lrbw7fw0-vm-test-run-switch-test-units
/nix/store/89b3css4yg53px4vd348k0iww4k88i2b-vm-test-run-switch-test-user
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602204
base-commit: 78b5916c707adc9f8d39029665064be10b48a0db
