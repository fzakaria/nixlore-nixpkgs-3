From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/haproxy: reload on config change
Date: Wed, 16 Dec 2026 19:26:25 +0000
Message-ID: <603373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603373
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The module sets up `ExecReload` for hot reloads but never tells systemd when to reload: no `reloadTriggers`. So after changing `services.haproxy.config` and running `nixos-rebuild switch`, the old config keeps running until a manual `systemctl reload haproxy`.

Add `reloadTriggers = [ haproxyCfg ];` so a config change reloads (not restarts) the service on switch, like nginx's `enableReload`.

Tested on x86_64-linux: `nix build .#nixosTests.haproxy` passes (incl. the manual `reload` subtest); `nixfmt --check` passes. Note: the VM test does not simulate a config-changing `switch`, so the trigger itself is covered by the standard `reloadTriggers` mechanism, not by an assertion.

Maintainer: [@vifino](https://github.com/vifino)

## Disclosure (automation/AI policy)

Prepared with LLM assistance: OpenCode (Muse Ember 1.1). I reviewed the diff and ran the tests above myself; the commit carries the matching `Assisted-by:` trailer.

Resolves #603365

## Things done

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See nixpkgs-review usage.
  - [ ] Package tests at `passthru.tests`.
  - [x] NixOS tests in `nixos/tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603373
base-commit: 3c73fea564e59247b46bab7e4b8630c5c5e0f74e
