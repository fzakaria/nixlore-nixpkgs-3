From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tlog: init at 15; nixos/tlog: init module
Date: Thu, 08 Oct 2026 15:59:48 +0000
Message-ID: <571777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571777
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008155948.Lw8E9dYKUe2oOKVte6kDdf5o8ws3GG-vBoSrmuZ_vpo@z>

Adds [tlog](https://github.com/Scribery/tlog) 15, a terminal I/O recorder that logs user sessions to the systemd journal (or a file/syslog) and replays them with `tlog-play`, plus a `programs.tlog` NixOS module so it can be used as an audited login shell.

- `tlog: init at 15` -- no patches. Journal support links `systemdLibs`. Built without utempter (upstream default); with it every recorded login failed because NixOS has no setgid `utempter` helper unless tmux/mosh enable one.
- `nixos/tlog: init module` -- `programs.tlog.{enable,package,users,settings}` (RFC 42 settings per program). Installs `tlog-rec-session` as a setuid/setgid `tlog` wrapper (so it can create the session locks in `/run/tlog`, which users cannot write to directly), and validates the generated `/etc/tlog/*.conf` with the real binaries at build time, since tlog rejects unknown keys at login. Users are recorded by listing them in `programs.tlog.users`, which sets their login shell to the wrapper; assertions reject names not declared in `users.users` and a shell overridden elsewhere, which would leave the user silently unrecorded. As in upstream's RPM, the wrapper is not added to `/etc/shells`, so recorded users cannot `chsh` away from it; the module docs list the remaining limitations.

The binaries refuse to start without `/etc/tlog/*.conf`; this is noted in `meta.longDescription` and handled by the module.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`nixosTests.tlog`: su, console login, ssh with and without pty, login shell set by `programs.tlog.users`, lock ownership, wrapper not in `/etc/shells`, journal replay via the generated `tlog-play.conf`)
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. ([nixpkgs-review-gha run](https://github.com/HritwikSinghal/nixpkgs-review-gha/actions/runs/46663049275): tlog built on x86_64-linux and aarch64-linux; nothing to build on darwin)
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (installCheck records and replays; also running on a NixOS server)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI disclosure: the package, module, test and this description were written with Claude Code (Claude Opus 5.5); both commits carry an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571777
base-commit: 07068a56f12bc1ea7e0dc5005d4c17b5ce6b83cd
