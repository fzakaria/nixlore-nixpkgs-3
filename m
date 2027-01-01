From: "Henzo-Hanz" <Henzo-Hanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.desktop-entry-lib: 3.1 -> 5.0
Date: Fri, 01 Jan 2027 00:53:15 +0000
Message-ID: <610005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610005
X-GitHub-Login: Henzo-Hanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`desktop-entry-lib` 3.1 writes the `StartupWMClass` key under the wrong name (`TryExec=<StartupWMClass value>`), producing a duplicate `TryExec=` line that corrupts the real `TryExec` path for downstream consumers. This is visible in Gear Lever on NixOS: integrating an AppImage whose embedded desktop file has `StartupWMClass` (most Electron apps) generates a `.desktop` entry with `TryExec=<bare name>` instead of the absolute AppImage path, so the app no longer shows up as installed and cannot be launched from the desktop file.

The bug was fixed upstream in JakobDev/desktop-entry-lib#3 (merged 2023-12-18, first released in 4.1). Gear Lever upstream already pins `desktop-entry-lib == 5.0` in its `requirements.txt`, and the only reverse dependency of this package in nixpkgs is `gearlever`, so bumping to 5.0 aligns nixpkgs with upstream and fixes the corrupted entries.

Packaging adjustments needed by 5.0:

- Its test suite now imports `jeepney`, `pyfakefs` and `pytest-subtests` (added to `nativeCheckInputs`); `jeepney` is also declared as the `xdg-desktop-portal` optional dependency, matching upstream's optional-dependencies.
- Upstream's pytest `addopts` require `pytest-cov` and coverage report generation, so they are cleared with `-o addopts=` — coverage tooling is not needed to run the suite.
- The pyfakefs-based tests (`test_get_icon_path`, `test_load_autostart`, `test_get_xdg_data_dirs`, and `test_entry.py::test_get_command`) terminate the builder inside the nix sandbox while passing outside of it, so they are disabled/deselected. The plain `test_get_command` in `test_action.py` still runs.

## Testing

Built both packages on nixpkgs master with an overlay overriding `desktop-entry-lib` to this version:

- `nix build` desktop-entry-lib 5.0: test suite runs, **38 passed, 6 deselected** (the pyfakefs-based tests listed above).
- `nix build` gearlever with the overridden `desktop-entry-lib`: succeeds; the closure contains `desktop-entry-lib-5.0`.
- Smoke test with the rebuilt gearlever in an isolated `$HOME`: `--list-installed` works, and `--integrate` of a real AppImage (Liner 2.2.0) generates a `.desktop` file with a single absolute `TryExec=` and `StartupWMClass=liner` preserved (previously corrupted/missing).

Related but separate: Gear Lever generating `Exec=` without `appimage-run` on NixOS is tracked upstream in mijorus/gearlever#549 and does not belong in this bump.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610005
base-commit: 2121e6e99a679b50cf90bf10d9c38ff46ad1ec4d
