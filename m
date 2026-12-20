From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/parallels-guest, prl-tools: fix prlcc lifecycle and clean up services
Date: Sun, 20 Dec 2026 10:23:56 +0000
Message-ID: <605020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605020
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fixes several service lifecycle and packaging issues in `hardware.parallels` (`nixos/modules/virtualisation/parallels-guest.nix`) and `prl-tools` (`pkgs/by-name/pr/prl-tools/package.nix`):

### `nixos/parallels-guest`
1. **Couple `prlcc.service` to `graphical-session.target` (`after` + `partOf`)**:
   - Without `after = [ "graphical-session.target" ]`, `prlcc` starts in parallel with the compositor (before Wayland/X11 sockets and environment variables are ready), causing its spawned `prlcp` (clipboard) and `prldnd` (drag-and-drop) helpers to fail display connection and exit immediately, and occasionally causing `prlcc` itself to fail GTK initialization (`cannot open display:`). Note: `after` improves startup ordering under standard systemd graphical sessions, though it is not a universal compositor-readiness guarantee across all WMs.
   - Without `partOf = [ "graphical-session.target" ]`, `prlcc` outlives graphical session teardown (delaying cleanup until `systemd-logind` stops the user manager, or leaving stale instances across logout/re-login or linger sessions).
2. **Avoid running `prlcc.service` in display manager greeters (`ConditionUser = "!@system"`, `ConditionEnvironment = "!XDG_SESSION_CLASS=greeter"`)**:
   - Under GDM 49+, the greeter runs a full `gnome-session` under a non-system UID (`gdm-greeter`, UID 60578+), which activates `graphical-session.target` and bypasses `ConditionUser = "!@system"`.
   - Running `prlcc` in a greeter exposes host clipboard/DnD helpers on the login screen (once startup ordering is fixed), runs `prlshprof` against the greeter home directory, and holds Parallels' graphical console ownership across login (in observed GNOME/GDM Wayland boots, the greeter `prlcc` hangs during VT deactivation until SIGKILL after 10s logind + 90s systemd stop timeout, delaying dynamic resolution in the user session by ~105s).
   - Uses negative `!XDG_SESSION_CLASS=greeter` rather than `=user` so minimal WMs / `startx` sessions that do not import `XDG_SESSION_CLASS` into `systemd --user` keep working. This is a best-effort guard and intentionally excludes system-UID graphical sessions.
3. **Add `KillMode = "mixed"` and `TimeoutStopSec = "5s"` to `prlcc.service`**:
   - `KillMode = "mixed"` lets `prlcc` shut down its own helper processes (`prlcp`, `prldnd`, `prlshprof`) before systemd kills remaining cgroup processes, avoiding Wayland cleanup crashes from concurrent `SIGTERM`.
   - `TimeoutStopSec = "5s"` is containment for the upstream `prlcc` hang while releasing graphical console ownership during session teardown/shutdown (avoiding the default 90s stall; note it does not fix the underlying vendor hang in scenarios without a stop job, such as fast user switching).
4. **Remove duplicate `prlshprint.service` and add soft `after = [ "cups.service" ]` to `prltoolsd.service`**:
   - `prltoolsd` already spawns `./prlshprint` directly; keeping a separate `systemd.services.prlshprint` (`bindsTo = [ "cups.service" ]`) causes two concurrent `prlshprint` processes when CUPS is enabled.
5. **Remove unused `PIDFile = "/var/run/prltoolsd.pid"` from `prltoolsd.service`**:
   - `prltoolsd` runs in the foreground (`-f`, `Type = "simple"`), so `PIDFile=` is unused and triggers systemd's `/var/run/` deprecation warning.

### `prl-tools`
6. **Remove broken pm-utils hibernate hook (`99prltoolsd-hibernate`)**:
   - Commit `71a4e2e9bcc3` dropped `mkdir -p $out/etc/pm/sleep.d` before `install -Dm644 ../99prltoolsd-hibernate $out/etc/pm/sleep.d`, installing it as a regular non-executable file at `$out/etc/pm/sleep.d`. NixOS does not use legacy `etc/pm/sleep.d` pm-utils hooks, so remove it.

Related: #556291

## Pre-undraft verification checklist
- [ ] Cold boot on GNOME/GDM Wayland: verify `journalctl -b _UID=60578` shows `prlcc.service` skipped by `ConditionEnvironment=!XDG_SESSION_CLASS=greeter`, `prlcc`/`prlcp`/`prldnd` all stay running after user login, and dynamic resolution works immediately.
- [ ] Verify logout/re-login and reboot teardown (no 90s hang).
- [ ] Verify shared printing with `services.printing.enable = true` (including CUPS startup/restart) and `false` after removing `prlshprint.service`.

## Automation/AI disclosure

Investigation, implementation, and this PR summary were assisted by Oh My Pi (Gemini 4 Neon and GPT-6.3 Astra) and reviewed by the maintainer.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605020
base-commit: e80db75af6aeccf45d609c7de47c5349236894e2
