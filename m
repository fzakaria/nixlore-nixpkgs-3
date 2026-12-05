From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird-combined: 0.85.2 -> 0.86.0
Date: Sat, 05 Dec 2026 11:53:28 +0000
Message-ID: <586160.c7437519481@nixpkgs.nixlore.dev>
In-Reply-To: <586160@nixpkgs.nixlore.dev>
References: <586160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586160#issuecomment-7437519481
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205115328.hF58aTbsv78d7Ltj3usVBIrr5n2e4a9wRL0XNPW2Ajw@z>

## Test report

I tested the current head commit `394104f67363e2f8fcc61143742de5b9ab92bcb7` with `nixpkgs-review` 4.0.0 (`nixpkgs-review pr 586160`). `nixpkgs-review` merged the PR onto master `c37168b` and built that state (`565635f`). All other builds and tests ran directly on the head commit. On macOS I used Nix 2.35.6.

### x86_64-linux

- `nixpkgs-review`: ✅ all 8 packages built: `netbird`, `netbird-combined`, `netbird-management`, `netbird-proxy`, `netbird-relay`, `netbird-signal`, `netbird-ui`, `netbird-upload`
- `nixosTests.netbird` ✅ and `nixosTests.netbird-relay` ✅ (the package's `passthru.tests`)

### aarch64-linux

- The same 8 packages ✅, all at version 0.84.1. Here I built without `nixpkgs-review`, directly with `nix build` on an aarch64-linux builder. `versionCheckHook` ran as part of the build.
- I did not run the NixOS tests on this platform.

### aarch64-darwin

- `nixpkgs-review`: ✅ 7 packages built, i.e. all except `netbird-ui`.
- `netbird-ui` does not evaluate on Darwin. `wails3` pulls in `webkitgtk_6_0` without a platform condition, and that package is marked broken there. This PR does not cause it: master with 0.83.2 and `nixos-26.11` fail the same way. The fix is in [#597898](https://github.com/NixOS/nixpkgs/pull/597898).

### Runtime

In addition, a NixOS VM test of my own passed with 0.84.1. It covers the combined server (`netbird-combined`) with the dashboard module, `netbird-proxy` and `netbird-upload`, plus two peers via `services.netbird.clients`. The peers connect with a setup key and with an SSO login. Traffic flows both between the peers and through the proxy.

### Notes for the maintainers

- From [0.84.0](https://github.com/netbirdio/netbird/releases/tag/v0.84.0) the CLI changes: global flags move to the subcommands, `--admin-url` is removed, and environment variables only apply to flags the respective command knows. The NixOS module does not appear to be affected, since the NixOS tests pass. For users with their own scripts, a note in the release notes would still be useful.
- [#595954](https://github.com/NixOS/nixpkgs/pull/595954) (0.84.0) is superseded by this PR and can be closed.

nixpkgs-review – x86_64-linux
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586160`
Commit: `394104f67363e2f8fcc61143742de5b9ab92bcb7`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- netbird
- netbird-combined
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-ui
- netbird-upload

nixpkgs-review – aarch64-darwin
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586160`
Commit: `394104f67363e2f8fcc61143742de5b9ab92bcb7`

---
### `aarch64-darwin`

  ✅ 7 packages built:

- netbird
- netbird-combined
- netbird-management
- netbird-proxy
- netbird-relay
- netbird-signal
- netbird-upload

---

*Disclosure per the nixpkgs policy: I prepared the tests and this comment with Claude Code and checked everything myself.*
