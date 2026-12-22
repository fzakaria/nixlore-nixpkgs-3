From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/zfs: support importing non-root pools in initrd and sharing keyring passphrases
Date: Tue, 22 Dec 2026 23:34:45 +0000
Message-ID: <606205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606205
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222233445.FwJ2IsLvfmxL4Z5BGudQd1XpgSBtVkOD6Kv2Rk4RCps@z>

Fixes #291223

## Motivation

Previously, during stage 1 (initrd) NixOS only imported ZFS pools that backed filesystems needed for boot (such as `/` or entries with `neededForBoot = true`). Non-root pools were not imported until stage 2, after initrd SSH had stopped (and, for pools mounted through `fileSystems`, before stage-2 `sshd` could start). As a result, users who wanted to unlock an encrypted non-root pool over SSH had to add a dummy mountpoint with `neededForBoot = true`.

In addition, enabling `boot.zfs.useKeyringForCredentials` only passed `--keyname=zfs-$ds` to `systemd-ask-password`. Three gaps prevented separate pools or datasets from reusing one passphrase:

- Each import unit used systemd's default `KeyringMode = "private"`, which prevented separate services from sharing the root user's kernel keyring.
- The key name included the dataset name, so each dataset stored and looked up a separate entry.
- The import script never passed `--accept-cached`, so `systemd-ask-password` never returned a passphrase that was already cached.

Finally, `systemd-ask-password` keeps entered passphrases in the root user's kernel keyring (`@u`) for 2.5 minutes, which survives switching to stage 2. When every encrypted pool unlocks in stage 1, stage 2 does not need those cached passphrases.

## What changed

This PR contains three self-contained commits.

### 1. `nixos/zfs: support importing non-root pools in initrd`

- Added `boot.zfs.pools.<name>.importInInitrd` (default `false`) so that any pool can be imported and unlocked during stage 1 alongside the root pool. Documented that a failed stage-1 import does not retry in stage 2 and that stage-2 `fileSystems` entries on the pool should set `nofail`.
- Added pools with `importInInitrd = true` to `initrdPools` and `allPools`. When at least one pool sets `importInInitrd = true` (`initrdExtraPools != [ ]`), the module also enables ZFS support in both initrd and stage 2 so that systems with a non-ZFS root filesystem work too.
- Added a top-level assertion (outside `lib.mkIf cfgZfs.enabled`) that `boot.initrd.enable` and initrd ZFS support are enabled when any pool sets `importInInitrd = true`, so that a pool is never silently dropped from both stage 1 and stage 2 even if ZFS is forced off in both stages.
- Filtered `getPoolMounts` in stage 1 so that mounts that are only needed in stage 2 are left out of the dependencies of stage-1 units.
- Configured import units in stage 1 for non-root pools to use `boot.zfs.forceImportAll` instead of `boot.zfs.forceImportRoot`, matching stage-2 behavior.
- Updated the `noauto` check in `createImportService` so that pools with `importInInitrd = true` stay attached to `zfs-import.target` even if all of their `fileSystems` entries set `noauto`.
- Moved `zfs-import.target` from `requiredBy` to `wantedBy` on `zfs-import-<pool>` units, while keeping filesystem mount units in `requiredBy`. That way, a failed root pool still triggers emergency mode through its mount unit, while a failed non-root pool no longer aborts `zfs-import.target` before sibling pools finish unlocking.
- Explicitly ordered `zfs-import.target` before `zfs.target` and `zfs.target` before `initrd.target` in stage 1, rather than relying on target default dependencies. Both targets remain wired with `wantedBy` so that a missing or failed non-root pool does not cause stage 1 to enter emergency mode.

### 2. `nixos/zfs: support sharing cached passphrases via the kernel keyring`

- Set `KeyringMode = "shared"` on `zfs-import-<pool>` units when `boot.zfs.useKeyringForCredentials` is enabled. Restored `example = true` on `boot.zfs.useKeyringForCredentials` and documented that `systemd-ask-password` keeps entered passphrases (including mistyped attempts) in the root user's kernel keyring (`@u`) for 2.5 minutes, where host root processes in stage 2 can read them until expiry.
- Added `boot.zfs.keyringKeyName` (default `null`, example `"zfs"`) so that users can pick a shared key name for prompted encrypted ZFS datasets. The option rejects empty or whitespace-only strings, CR/LF newlines, and strings of 4096 bytes or more, with a matching type description (`non-empty single-line string shorter than 4096 bytes`). Setting it enables `boot.zfs.useKeyringForCredentials` by default so that multiple pools or datasets with the same passphrase can unlock after one prompt, including across stage 1 and stage 2. Users can set it to `"cryptsetup"` to share a passphrase with LUKS volumes that `systemd-cryptsetup` unlocks (with a note about the parallel stage-1 race unless ordered after `cryptsetup.target`, or unless the ZFS pool is imported in stage 2).
- Added `flock` from systemd's `util-linux` package to `boot.initrd.systemd.storePaths` and used `/run/zfs-load-key.lock` to serialize the cache check, interactive prompt retries, and `zfs load-key` calls. The script creates the lock file with mode `0600` inside a subshell (restoring `umask` afterward) and closes fd 9 before invoking child commands, so that unprivileged local users cannot block stage-2 pool imports by holding a read-only `flock`. Disk discovery and `zpool import` still run in parallel, while a second import unit waits for the first unit to store a passphrase in the keyring before prompting.
- Changed the initial attempt in the import script to call `systemd-ask-password` with `--accept-cached --multiple` and try every cached passphrase against `zfs load-key`. If the user submits an empty line when the keyring is empty, the script passes a newline to `zfs load-key` so that ZFS still prints an error. The script saves the last error message and prints it to stderr only if none of the cached passphrases match. That way, a mistyped passphrase still prints the error from ZFS, while failed attempts with earlier cached passphrases produce no error output when a later cached passphrase succeeds. If none of the cached passphrases match, the script falls back to interactive prompts without `--accept-cached`, still storing the new entry under the same key name.

### 3. `nixos/zfs: support clearing cached passphrases from the keyring after initrd`

- Added `boot.zfs.clearKeyringAfterInitrd` (default `false`, example `true`). When both this option and `boot.zfs.useKeyringForCredentials` are enabled (and at least one pool imports in initrd), NixOS adds `zfs-clear-keyring.service` in stage 1 with `KeyringMode = "shared"` and adds `keyctl` from `pkgs.keyutils` to `boot.initrd.systemd.storePaths`.
- Ordered `zfs-clear-keyring.service` after `zfs-import.target` and all stage-1 `zfs-import-<pool>.service` units (plus `cryptsetup.target` when `boot.zfs.keyringKeyName == "cryptsetup"`), and before `zfs.target` so that it finishes before switching to stage 2.
- The unit revokes and unlinks either the shared `boot.zfs.keyringKeyName` entry or each per-dataset `zfs-<dataset>` entry under `initrdPools` from `@u`. Per-pool commands are unrolled in Nix (`lib.concatMapStringsSep`) so that single-pool configurations pass `systemd.enableStrictShellChecks` without `SC2043`. Loaded ZFS encryption keys remain intact inside the ZFS kernel module, so existing datasets stay mounted and new child datasets can still be created.
- Added a NixOS 27.05 release-notes entry in `nixos/doc/manual/release-notes/rl-2705.section.md` covering all three new options.

## Backwards compatibility and limitations

- Leaving `boot.zfs.pools.<name>.importInInitrd` at its default (`false`) keeps non-root pools in stage 2.
- Leaving `boot.zfs.clearKeyringAfterInitrd` at its default (`false`) keeps cached passphrases in `@u` for 2.5 minutes into stage 2 (matching `systemd-cryptsetup` and supporting stage-1 to stage-2 reuse).
- Leaving `boot.zfs.keyringKeyName` as `null` keeps the existing per-dataset key name (`zfs-<dataset>`) when `boot.zfs.useKeyringForCredentials = true`. Separate pools or datasets will not try each other's passphrases in that mode. However, entered passphrases are now retained in root's kernel keyring across services (fixing the previous `KeyringMode = "private"` behavior), and concurrent pool imports now prompt one at a time.
- Clevis unlocking (`boot.initrd.clevis`) still only inspects datasets listed in `config.system.build.fileSystems`. Pools that set `importInInitrd = true` without `fileSystems` entries are not covered here and can be handled in a follow-up PR.

## Testing

- Added `nixosTests.zfs.initrd-extra-pool`, which unlocks an encrypted non-root pool over initrd SSH using `command="systemctl default"` alongside a failing sibling pool (`broken`) whose key file is missing. It checks that `broken` failing does not stop `extra` from unlocking, that stage 2 mounts both a native dataset and a legacy dataset from `fileSystems`, that neither pool has a stage-2 import unit, and that the journal contains no systemd ordering cycles.
- Added `nixosTests.zfs.keyring-credentials` with four subtests (deriving the QEMU serial console device from `qemu-common.nix` and waiting only on the prompt line to avoid journald reordering races; specialisations omit `boot.supportedFilesystems.zfs` to cover auto-enabling ZFS for `importInInitrd` pools):
  - Two stage-1 pools share one passphrase: the test submits an empty line, then a wrong passphrase, then the shared passphrase, and finally a different passphrase for `pool2/other`. It checks that the prompt appears exactly 4 times, that `"Incorrect key"` appears exactly 3 times (and `"Incorrect key provided for 'pool2/other'"` once, proving earlier failed cached keys produce no error output), that `/run/zfs-load-key.lock` has mode `600`, that a `noauto`-only legacy mount stays unmounted until `mount` runs manually, and that `@u` still holds the `zfs` key in stage 2 when `clearKeyringAfterInitrd` is `false`.
  - A passphrase entered in stage 1 unlocks a stage-2 pool listed in `boot.zfs.extraPools` with no second prompt (verified by checking that the serial prompt appears exactly once).
  - Per-dataset keyring mode (`boot.zfs.useKeyringForCredentials = true`, `keyringKeyName = null`, `clearKeyringAfterInitrd = true`) prompts separately for `pool1`, `pool2`, and `pool2/same` (covering `/` in `--keyname=zfs-pool2/same`), and confirms that `zfs-pool1`, `zfs-pool2`, and `zfs-pool2/same` are absent from `@u` in stage 2.
  - Shared mode with `clearKeyringAfterInitrd = true` prompts once for both stage-1 pools, confirms that `zfs` is absent from `@u` in stage 2, confirms that both pools remain unlocked and mounted, and creates a new child dataset (`pool2/after-clear`).
- Ran `nixosTests.zfs.series_2_4` to check for regressions in existing ZFS tests.
- Confirmed that `boot.zfs.keyringKeyName` rejects `""`, `"   "`, `"zfs\n"`, `"zfs\r"`, and a 4096-byte string with `non-empty single-line string shorter than 4096 bytes`, that `boot.zfs.pools.extra.importInInitrd = true` triggers the assertion both when `boot.initrd.enable = false` and when ZFS is forced off in both stages, and that `zfs-clear-keyring.service` (plus `cryptsetup.target` ordering and `keyctl` in `storePaths`) evaluates only for the intended combinations.
- Confirmed that all six generated ZFS unit scripts (`zfs-import-*` across shared, per-dataset single-pool, no-keyring, and stage-2 modes, plus shared and single-pool per-dataset `zfs-clear-keyring`) build cleanly under `systemd.enableStrictShellChecks = true` and pass `shellcheck` with zero warnings.
- Confirmed that both `nixos/modules/tasks/filesystems/zfs.nix` and `nixos/tests/zfs.nix` pass `nixfmt --check`, and that `nixosOptionsDoc` builds `boot.zfs` option docs cleanly.
- Tested commits 1 and 2 on real hardware with a two-pool encrypted setup (an SSD root pool and an HDD data pool using `importInInitrd = true` and `keyringKeyName = "zfs"`, unlocked over initrd SSH). Both pools imported in parallel during stage 1; entering the shared passphrase once unlocked both pools, created `/run/zfs-load-key.lock` with mode `600`, left no stage-2 import unit for the data pool, and booted cleanly into stage 2 with no failed units and no systemd ordering cycles.

AI assistance: developed with Antigravity (Neon), reviewed and tested on real hardware by the author.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606205
base-commit: df6653a7ec8dc8c4488e0f8b14591fb6a3fe6554
