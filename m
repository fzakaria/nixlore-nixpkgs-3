From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/auto-upgrade: add live-switch automatic rollback
Date: Tue, 08 Dec 2026 20:18:53 +0000
Message-ID: <599560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599560
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208201853.DYeOK64SFbr5acZ8w75snZFvXVRGiWyTrReChTCBlKg@z>

## Summary

Add live-switch automatic rollback to `system.autoUpgrade` via a new `system.autoUpgrade.rollback` submodule:

- `rollback.enable`: boolean option to enable automatic rollback of failed live upgrades (default `false`)
- `rollback.timeout`: systemd time span string (default `"60s"`) within which activation and the health check must succeed
- `rollback.healthCheck`: `nullOr lines` shell script run after activating the new generation; must exit 0 before `timeout` to commit

An assertion requires `system.autoUpgrade.operation == "switch"` when rollback is enabled. `allowReboot` remains compatible: kernel/initrd/kernel-modules changes commit the boot profile and take the shared `rebootWindow` + `shutdown -r +1` path without running live-switch `healthCheck` or live-switch rollback (documented on `rollback.enable`), while non-reboot live switches use the rollback guard.

## Flow

When `rollback.enable` is set, `nixos-upgrade.service`:

1. Streams `nixos-rebuild build` output to the journal in a temporary directory and resolves `$tmpdir/result` without mutating `/nix/var/nix/profiles/system` or the bootloader.
2. With `allowReboot`, if kernel/initrd/kernel-modules differ from `/run/booted-system`, updates the system profile and bootloader (restoring the previous boot generation if bootloader installation fails) and follows the shared `rebootWindow` + `shutdown -r +1` gate.
3. If the built closure already equals `/run/current-system`, repairs `/nix/var/nix/profiles/system` and bootloader entries if the profile disagrees with the live system (e.g. after a previous post-activation commit failure), otherwise exits 0 as a no-op.
4. Arms a transient `--service-type=oneshot` `systemd-run` guard timer/unit (`nixos-upgrade-rollback.{timer,service}`, `--on-active=<timeout>`, `AccuracySec=1s`). Transient units live in `/run/systemd/transient`, so `switch-to-configuration`'s `daemon-reload` and unit reconciliation never cancel them.
5. Runs `switch-to-configuration test` and the optional `healthCheck` inside an isolated transient unit (`nixos-upgrade-activate.service`, `TimeoutStopSec=5s`).
6. On activation/`healthCheck` failure or timeout, the single oneshot `nixos-upgrade-rollback.service` atomically claims rollback (via symlink creation), stops `nixos-upgrade-activate.service` (letting systemd quiesce its entire cgroup with `SIGTERM → SIGKILL` and release `/run/nixos/switch-to-configuration.lock`), and reverts via the previous generation's `switch-to-configuration test`; `nixos-upgrade.service` exits non-zero.
7. On success, atomically claims commit, disarms the guard timer, updates `/nix/var/nix/profiles/system`, and runs `switch-to-configuration boot` to update bootloader entries without re-restarting units. If profile or bootloader installation fails, it compensates live/profile/boot state back to the previous generation and exits non-zero.

## Design notes

The option surface is deliberately implementation-agnostic (`enable`, `timeout`, `healthCheck` describe *what* happens, not *how*): the service script can later delegate to `nixos-rebuild-ng` if it gains native rollback flags, without changing user configuration. Grouping options under `rollback.*` also leaves room for a future `rollback.boot.*` extension for boot-time rollback.

## Testing

New VM test `nixosTests.auto-upgrade-rollback` (registered in `nixos/tests/all-tests.nix`), verified locally with `nix-build -A nixosTests.auto-upgrade-rollback --no-out-link` (all 9 subtests pass):

- **Failing `healthCheck`**: v2 activates and runs the health check, then live system and system profile both return to v1; `nixos-upgrade.service` fails.
- **Hung `healthCheck`**: exceeds the short test timeout; the transient guard timer fires and reverts live system and profile to v1.
- **Hung activation (TERM-resistant)**: an activation script that ignores `SIGTERM` while holding the activation lock is quiesced via `nixos-upgrade-activate.service` stop (`SIGTERM → SIGKILL`), `healthCheck` never runs, and live system and profile revert to v1.
- **Failed timer rollback**: when reverting to v1 itself fails, `nixos-upgrade.service` still exits as failed rather than hanging.
- **Bootloader commit failure**: injected GRUB update failure restores the previous boot entry, profile, and live system.
- **Passing `healthCheck`**: v2 stays active and becomes the default system profile/boot generation.
- **Inconsistent-profile no-op repair**: when already live on target while `/nix/var/nix/profiles/system` points to v1, repairs profile and bootloader (restoring boot on failure) without re-running `healthCheck`.
- **No-op**: already running and committed on the target generation exits 0 cleanly.
- **Profile commit failure**: broken profile path post-activation reverts the live system to v1; after repairing the fixture, a subsequent run commits v2 cleanly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599560
base-commit: cd15221ff7b42bb14f8b445b096d946af382b181
