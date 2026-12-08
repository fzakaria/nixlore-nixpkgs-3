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
Message-ID: <20261208201853.6vOfBiKKZWjocVHrnYDxYU-eSKNjzUS14FzGx6zB3sY@z>

## Summary

Add live-switch automatic rollback to `system.autoUpgrade` via a new `system.autoUpgrade.rollback` submodule:

- `rollback.enable`: `lib.mkEnableOption "automatic rollback of failed live upgrades"` (default `false`)
- `rollback.timeout`: systemd time span string (default `"60s"`) within which activation and the health check must succeed
- `rollback.healthCheck`: `nullOr lines` shell script run after activating the new generation; must exit 0 before `timeout` to commit

An assertion requires `system.autoUpgrade.operation == "switch"` when rollback is enabled. `allowReboot` remains compatible: kernel/initrd/kernel-modules changes still take the existing `boot` + `rebootWindow` + `shutdown -r +1` path, and only non-reboot live switches use the rollback guard.

## Flow

When `rollback.enable` is set, `nixos-upgrade.service`:

1. Builds the target toplevel without mutating `/nix/var/nix/profiles/system` or the bootloader; exits 0 as a no-op if the built path equals the current system.
2. With `allowReboot`, if kernel/initrd/kernel-modules differ from `/run/booted-system`, follows the existing `boot` + reboot-window + reboot path.
3. Otherwise arms an independent transient `systemd-run` guard timer (`--on-active=<timeout>`, transient units so `switch-to-configuration`'s `daemon-reload` never cancels it) that reverts via the previous generation's `switch-to-configuration test`.
4. Activates with the new generation's `switch-to-configuration test` and runs `healthCheck` if configured.
5. On activation or health-check failure, reverts immediately to the previous generation, disarms the guard, and exits non-zero.
6. On success, disarms the guard, updates `/nix/var/nix/profiles/system`, and runs `switch-to-configuration boot` to update the bootloader without re-restarting units.

## Design notes

The option surface is deliberately implementation-agnostic (enable/timeout/healthCheck describe *what* happens, not *how*): the service script can later delegate to `nixos-rebuild-ng` if it gains native rollback flags, without changing user configuration. Leaving the options under `rollback.*` also keeps room for a future `rollback.boot.*` extension for boot-time rollback.

## Testing

New VM test `nixosTests.auto-upgrade-rollback` (registered in `nixos/tests/all-tests.nix`), verified locally:
```
nix-build -A nixosTests.auto-upgrade-rollback --no-out-link
```
Passing scenarios:

- **Failing healthCheck**: v2 activates and runs the health check, then live system and system profile both return to v1; `nixos-upgrade.service` fails.
- **Hung healthCheck**: exceeds the short test timeout, the transient guard timer fires and reverts live system and profile to v1.
- **Passing healthCheck**: v2 stays active and becomes the system profile/default generation.
- **No-op**: already running the target generation exits 0 without changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599560
base-commit: cd15221ff7b42bb14f8b445b096d946af382b181
