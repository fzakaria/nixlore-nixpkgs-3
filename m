From: "kevinastone" <kevinastone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/cage: drop leaked PAM capabilities in ExecStart
Date: Tue, 22 Dec 2026 05:00:39 +0000
Message-ID: <605855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605855
X-GitHub-Login: kevinastone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop Linux capabilities leaked during PAM session setup before `exec`'ing `cage` in `cage-tty1.service`.

### Problem

When `services.cage` launches a program that invokes `bubblewrap` (`bwrap`) — such as AppImages wrapped with `appimageTools.wrapType2`, `buildFHSEnv` binaries, or Flatpak applications — `bwrap` aborts immediately with:

```
bwrap: Unexpected capabilities but not setuid, old file caps config?
```

### Root Cause

`cage-tty1.service` configures both `User = cfg.user` and `PAMName = "cage"` (which runs `pam_systemd.so`). During privileged PAM session setup as `root` prior to `setuid()`, `PR_SET_KEEPCAPS` / ambient capabilities leak Linux capabilities into `cage` and all child processes it spawns.

Unit-level `CapabilityBoundingSet = ""` cannot be used because `PAMName` and `TTYReset` execute as `root` before `setuid()` and require privileges. By the time `ExecStart` runs, PAM/TTY setup and `setuid(cfg.user)` have completed, and `cage` itself requires no Linux capabilities (it acquires its DRM device from `systemd-logind` via `libseat`).

Wrapping `ExecStart` with `setpriv --inh-caps -all --ambient-caps -all` (without `--no-new-privs`, preserving setuid wrapper functionality) zeroes `CapInh`, `CapAmb`, `CapPrm`, and `CapEff` across `execve()` into `cage`.

### Verification

- Reproduced `bwrap: Unexpected capabilities but not setuid, old file caps config?` (`rc = 1`) in `nixosTests.cage` prior to the fix.
- Added regression assertions to `nixos/tests/cage.nix` checking that `CapInh`, `CapPrm`, `CapEff`, and `CapAmb` are all `0` for `cage` and its child process, and that `bwrap --ro-bind / / true` succeeds.
- Verified `nixosTests.cage` builds and passes on `x86_64-linux`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605855
base-commit: e5a0fbab4bb1064a1cc5dd263e41c93b81f4f795
