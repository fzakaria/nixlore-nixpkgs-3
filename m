From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd: 245.3 -> 245.5
Date: Wed, 29 Apr 2020 23:51:08 +0000
Message-ID: <86363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86363
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps systemd to the latest stable release, 245.5.

I regenerated the patches - `git am` seems to be a bit more picky than `patch -p1 < $file`.

Changelog:
```* 9a506b7e92 - (tag: v245.5, systemd-stable/v245-stable) network: use "FooOverUDP" as one word (12 days ago) <Zbigniew Jędrzejewski-Szmek>
* c5e3469059 - network: fix static assertion on IPPROTO_MAX range (12 days ago) <Zbigniew Jędrzejewski-Szmek>
* a71980e030 - resolved: tone down comment in /run/systemd/{stub-,}resolve.conf (12 days ago) <Lennart Poettering>
* 7a2b5237d1 - logind: skip polkit query with --no-wall (12 days ago) <Zbigniew Jędrzejewski-Szmek>
* e7ee906371 - verify: ignore nonexistent executables if required (12 days ago) <Giedrius Statkevičius>
* 037b5e2281 - hwdb: optimize isatty()-per-line away (12 days ago) <Lennart Poettering>
* 2099a9e58d - fileio: extend comment a bit (12 days ago) <Lennart Poettering>
* abbfa8fdfa - fileio: optionally allow telling read_line_full() whether we are processing a tty or not (12 days ago) <Lennart Poettering>
* 10731dde42 - fileio: fileno() can realistically return -1 (12 days ago) <Lennart Poettering>
* 40b2a5975c - coredumpctl: support --file=PATH (12 days ago) <Frantisek Sumsal>
* 059211c7c6 - Fix pam_systemd_home's debug parameter to match man page description (12 days ago) <Joel Shapiro>
* c4883fe438 - core: make sure ProtectHostname= is handled gracefully in containers lacking seccomp (12 days ago) <Lennart Poettering>
* 3ad42f3837 - test: wait a bit after stopping the test service (13 days ago) <Frantisek Sumsal>
* 76e0d8b380 - catalog: add entry for SD_MESSAGE_UNSAFE_USER_NAME (13 days ago) <Lennart Poettering>
* ed86450ff4 - docs: hook up the new USER_NAMES document everywhere (13 days ago) <Lennart Poettering>
* 64fdacd5f1 - user-util: rework how we validate user names (13 days ago) <Lennart Poettering>
* 110d89cb65 - userdbctl: drop redundant user name validity check (13 days ago) <Lennart Poettering>
* f0300901ba - man: explicitly note that ExecSt*Post does count for After/Before ordering (13 days ago) <Luca Boccassi>
* 78b3f7348d - sleep: improve log msg slightly (13 days ago) <Lennart Poettering>
* 680d485902 - man: correct the default slice for systemd-run units (13 days ago) <Lennart Poettering>
* e04ee3c708 - hwdb: Update database of Bluetooth company identifiers (13 days ago) <Marcel Holtmann>
* d830b0574e - detect-virt: also detect "microsoft" as WSL (13 days ago) <Zbigniew Jędrzejewski-Szmek>
* dea7e0dd97 - dbus-execute: show also ProtectClock (13 days ago) <Topi Miettinen>
* 8a2b89b5d6 - man: add note that --no-hostname has limited effect (13 days ago) <Zbigniew Jędrzejewski-Szmek>
* 8b0368f511 - journal-remote: fix description of option (13 days ago) <Zbigniew Jędrzejewski-Szmek>
* da2125b6a2 - capability: don't skip ambient caps setup if we actually have something to set (13 days ago) <Lennart Poettering>
* e3b6d65c53 - shared/dissect-image: log messages from cryptsetup (13 days ago) <Topi Miettinen>
* 9c61b53c74 - resolve: reload /etc/hosts on inode change (13 days ago) <Giedrius Statkevičius>
* d540b947f4 - string-util: make sure we eat even half complete words in split() (13 days ago) <Lennart Poettering>
* 3fa7fdce59 - udev: Fix SIGSEGV in AlternativeNamesPolicy handling (13 days ago) <Lénaïc Huard>
* 2c4229221c - (tag: v245.4) man: mention that stdout logging works the same as stderr logging (4 weeks ago) <Lennart Poettering>
* 1e4711af5b - userwork: fix signal worker sends to manager requesting more workers (4 weeks ago) <Lennart Poettering>
* c7f9da1e4a - units: do not pull in home.mount from systemd-homed.service (4 weeks ago) <Lennart Poettering>
* 3469a951fa - home: fix several typos (4 weeks ago) <Vito Caputo>
* 2c5ae0f58a - homectl: fix a typo (4 weeks ago) <Piero La Terza>
* 5eedafd01a - import: Only keep RO copy if ETag header is set (4 weeks ago) <Kevin Kuehler>
* 5b434d7209 - nss-systemd: add missing jump to unlock mutex (4 weeks ago) <Zbigniew Jędrzejewski-Szmek>
* 1a2f596bcb - basic: Fix capability_ambient_set_apply for kernels < 4.3 (4 weeks ago) <Kevin Kuehler>
* e4b7c40dca - sd-journal: remove the dead code and actually fix #14695 (4 weeks ago) <Michal Sekletár>
* a0b77ea24b - user-util: switch order of checks in valid_user_group_name_or_id_full() (4 weeks ago) <Lennart Poettering>
* d71c24910d - user-util: Allow names starting with a digit (4 weeks ago) <Balint Reczey>
* 9ac3070285 - Remove stale doc about PrivateNetwork and type (4 weeks ago) <Zhu Li>
* d822e2a524 - Add `shell` to machinectl ZSH completion (4 weeks ago) <Pieter Lexis>
* 60521ea904 - Silence Wstring-plus-int warning when using clangd with GCC. (4 weeks ago) <Daan De Meyer>
* e6fcb95f4a - path-lookup: Use default value for XDG_CONFIG_DIRS if environment is not set (4 weeks ago) <David Edmundson>


```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86363
base-commit: 8882516056f19f4a12fabd70084f4f246db9f30c
