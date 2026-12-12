From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rea: 7.2.0, source-built helpers, and a skills output
Date: Sat, 12 Dec 2026 20:05:19 +0000
Message-ID: <601512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601512
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212200519.PgQ6FyAstgqAqUFE_MMzv5CUQJ0n-sYmGheJ6uITIzY@z>

## Summary

- [REA 7.2.0](https://github.com/morluto/rea/releases/tag/rea-agents-7.2.0)
- [Upstream Darwin helper support](https://github.com/morluto/rea/pull/19319)
- [Related Nixpkgs proposal](https://github.com/NixOS/nixpkgs/pull/574658)

| | Before | After |
| --- | --- | --- |
| Node | `nodejs` + engine substitutions | `nodejs_24` |
| PTY | `@lydell/node-pty-*` prebuilds | Lydell `v1.1.0` + `node-gyp` |
| macOS Swift helpers | Runtime `xcrun swiftc` | `bridge/process/rea-process-token-reader` + `bridge/native/rea-native-ui` |
| Outputs | `out` | `out`, `skills` |
| Linux process inventory | System `ps` / caller PATH | System `ps` / Nix store `procps` in the shared resolver |
| Frida | npm package without a native binding | omitted |
```text
 pkgs/by-name/re/rea/darwin-helpers.nix |  41 ++++++++++++++++++
 pkgs/by-name/re/rea/node-pty.nix       |  68 ++++++++++++++++++++++++++++++
 pkgs/by-name/re/rea/package.nix        | 112 ++++++++++++++++++++++++++++++++++++++++---------
 pkgs/by-name/re/rea/smoke-test.mjs     | 119 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 pkgs/by-name/re/rea/smoke-test.nix     |  13 ++++++
 5 files changed, 333 insertions(+), 20 deletions(-)
```
## Evidence

| Environment | Result |
| --- | --- |
| x86_64-linux | REA 7.2.0 sandbox build and `rea.tests.smoke` passed, including direct Node PTY capture with empty PATH |
| aarch64-linux | Evaluation passed |
| aarch64-darwin | Package and smoke-test evaluation passed |
| x86_64-freebsd | Evaluation passed |
| `rea.skills` | 0 store references |
```sh
nix-build --no-out-link -A rea -A rea.tests.smoke
```
**Assisted-by** · Codex (`gpt-6.2-sol`) · code, tests, draft preparation

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601512
base-commit: bfadd2e41f9548b1dbd85da0cbbef2d58b472082
