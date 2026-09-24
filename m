From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/t3code: init
Date: Thu, 24 Sep 2026 10:32:36 +0000
Message-ID: <566470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260924103236.Hskhu6xRBHthFTfjCI4ESbgraa543tx2OQ1BxIXT4g0@z>

Depends on #555814 (`t3code-cli`).

Adds a NixOS module for [T3 Code](https://t3.codes):
```nix
services.t3code.enable = true;
```
Upstream ships `t3 service install`, which turns on linger, installs a pinned `t3` from npm into `~/.t3/runtime`, and runs it under a launcher that updates itself. This module installs the same kind of systemd user unit, but runs `t3 serve` straight from the store, with upstream's kill and OOM settings. Remote self-update requests are disabled, because the server isn't running under upstream's launcher.

- `user` defaults to `t3code`, which is created when left at the default. Set it to your own account to let agents work on your repositories and provider credentials. State lives in that user's `~/.t3`.
- The unit is a user unit (`ConditionUser = cfg.user`) with linger enabled, so it starts at boot and runs inside the user's systemd manager. That keeps upstream's per-agent `systemd-run --user --scope` scopes and their memory limits. Logs: `journalctl _SYSTEMD_USER_UNIT=t3code.service`.
- `cfg.package` is installed for the user. Pair a client with `t3 auth pairing create` as that user. Like upstream, `t3 serve` also prints a one-time admin pairing token (expires after 5 minutes) on start, so it ends up in the user journal.
- `host` defaults to `127.0.0.1` (same as upstream) and `port` to `3773`. `openFirewall` is available for remote access; anyone reaching a non-loopback address can drive agents as `user`.
- Telemetry (PostHog) is off by default through `T3CODE_TELEMETRY_ENABLED = mkDefault "false"`.
- Provider CLIs come from the existing package overrides, e.g. `package = pkgs.t3code-cli.override { enableClaude = true; }`.

The VM test waits for `user@1000.service` before any login, checks that the server has `XDG_RUNTIME_DIR` and that a scope can be started in `app-t3code-agents.slice`, waits for the "server is ready" log line (upstream accepts TCP connections before its HTTP handler is attached: pingdotgg/t3code#12215), and runs `t3 auth pairing create` through PATH.

cc @iamanaws @qweered as `t3code` maintainers: this adds `passthru.tests.nixos` to the package. Happy to add you as module co-maintainers if you want to be.

AI disclosure: the module and test were drafted with Claude Code (Claude Opus 5.5) and reviewed by me. The commits carry `Assisted-by:` trailers. The upstream behavior relied on here (unit template, default bind address, telemetry switch, startup pairing token, agent scopes, self-update gating, startup race) was checked against the shipped bundle and reproduced in the VM test.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566470
base-commit: 1c6d74420af11040c7b3eb94865e1ef7ecc28049
