From: "KakatkarAkshay" <KakatkarAkshay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/envfs: keep fallback-path stable across generations
Date: Sat, 19 Dec 2026 17:13:52 +0000
Message-ID: <604732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604732
X-GitHub-Login: KakatkarAkshay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The envfs module passes the fallback directory (the one providing `sh` and `env`) as `fallback-path=/nix/store/…-fallback-path`. That store path changes whenever `environment.binsh`, `environment.usrbinenv` or `services.envfs.extraFallbackPathCommands` changes. Because only the mount options changed, `switch-to-configuration` reloads `usr-bin.mount`, which remounts it. envfs can't apply options on a FUSE remount (Mic92/envfs#108) and logs `Ignoring remount request.`, so the daemon keeps the fallback from the generation it was mounted in.

Once that generation is garbage-collected, the fallback directory no longer exists. Any `/bin/sh` or `/usr/bin/env` lookup that relies on the fallback then fails with ENOENT: a process with no `PATH`, or one whose `PATH` lacks the binary. Since `/bin` became a symlink to `usr/bin`, that includes every `/bin/sh` from such processes.

This change points the mount at `/etc/envfs/fallback-path`, a symlink that activation updates to the current generation's directory. envfs resolves the fallback on every lookup, so the mount options stay the same across generations and a switch takes effect without a remount.

The new subtest switches to a specialisation with an extra fallback entry and checks that the entry resolves through the running mount. It fails without the module change:

```
!!! Test "switching applies a new fallback path to the running mount" failed with error: "command `PATH= /usr/bin/hello` failed (exit code 127)"
```

Systems that switch to this change keep the old fallback until `usr-bin.mount` is restarted or the machine reboots, since that switch itself only remounts.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.envfs` passes with the change and fails without it (run on top of nixos-unstable 23bf3288d87f)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604732
base-commit: 48646f6a213e74e8840fc6d4b6e71d12bad977f2
