From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Sun, 01 Nov 2026 22:06:31 +0000
Message-ID: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101220631.T5gn_s2L_kIJTCVwrDWG-u1UM2WvRYycf0SR-sGczqk@z>

The archived [gsd-2 repository](https://github.com/gsd-build/gsd-2) directs users to OpenGSD Pi. Replace `gsd` 3.0.0 with `opengsd` 1.24.3 and add `gsd = opengsd` so existing configurations use the replacement. OpenGSD restarted release numbering at 1.0.0.

The new package uses the pnpm workspace build and compiles the Rust engine from source. Both the engine build and installed addon declare system `libgit2`, as required by the current Rust setup hook. The updated Pi terminal addon also declares system `libxcb` on Linux. It uses Nixpkgs' default `nodejs` for the build, native headers, and CLI wrappers, replacing Node.js 22. It preserves `gsd` and `gsd-cli`, installs the upstream MCP server, repairs workspace links, and removes unused platform binaries.

[OpenGSD Pi release notes](https://github.com/open-gsd/gsd-pi/releases/tag/v1.24.3)

Changes from 1.23.0 to 1.24.3 that affect users:

- 1.24.0 validates worktree names before cleanup; upstream lists this as a breaking change.
- Command-valued configuration must use `allowedCommandPrefixes` or `GSD_ALLOWED_COMMAND_PREFIXES`. An empty settings list disables command values. Pipelines must be placed in scripts; package references use a restricted character set and cannot start with a hyphen.
- Setup no longer offers Anthropic Vertex (Claude through Google Cloud). Stored sign-in data remains, but it does not count as a working setup.

The 1.24.3 patch release fixes tool selection in the terminal, RPC, and MCP interfaces, improves session and process checks, and continues truncated answers. Its changelog lists no new breaking changes.

No backport is recommended because this replacement and the 1.24 series change user configuration and behavior.

The 27.05 release notes describe the replacement, alias, and configuration changes.

Tracking: #581880

Tested on x86_64-linux only, with Node.js 26.15.1:

- [nixpkgs-review passed](https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-8216048782) on `934cd647c7e5`, with one package built. The run used local evaluation, an explicit checkout of the head commit, and `--package opengsd`.
- From the review result, `bin/gsd --version` prints `1.24.3`, and `bin/gsd --help` prints usage and exits 0.
- `gsd.drvPath == opengsd.drvPath` evaluates to `true`. No passthru tests are defined.
- The recipe's version and native-addon install checks pass.
- Neither the build dependency graph nor the runtime closure contains Node.js 22.
- `nixfmt --check` and `git diff --check` pass.

AI assistance: Codex (gpt-6.1-sol) produced the packaging changes, PR text, and temporary runtime smoke checks.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581972
base-commit: 2dd056a8f31f0e0197f2d7472b9b35ba1abf1a89
