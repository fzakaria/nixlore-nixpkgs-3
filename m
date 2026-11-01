From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gsd: replace with opengsd 1.24.2
Date: Sun, 01 Nov 2026 22:06:31 +0000
Message-ID: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101220631.0I9empM18aGzdRC0R5-SNPAY0qHcFSaFN3fyR7EpT54@z>

The archived [gsd-2 repository](https://github.com/gsd-build/gsd-2) directs users to OpenGSD Pi. Replace `gsd` 3.0.0 with `opengsd` 1.23.0 and add `gsd = opengsd` so existing configurations use the replacement. OpenGSD restarted release numbering at 1.0.0.

The new package uses the pnpm workspace build and compiles the Rust engine from source. Both the engine build and installed addon declare system `libgit2`, as required by the current Rust setup hook. It uses Nixpkgs' default `nodejs` for the build, native headers, and CLI wrappers, replacing Node.js 22. It preserves `gsd` and `gsd-cli`, installs the upstream MCP server, repairs workspace links, and removes unused platform binaries.

[OpenGSD Pi release notes](https://github.com/open-gsd/gsd-pi/releases/tag/v1.23.0)

Tracking: #581880

Tested on x86_64-linux only, with Node.js 24.22.3:

- [nixpkgs-review passed](https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-7628005136) on `28d6daed7098`, with one package built. The run used local evaluation, an explicit checkout of the head commit, and `--package opengsd`.
- From the review result, `bin/gsd --version` prints `1.23.0`, and `bin/gsd --help` prints usage and exits 0.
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
  - [ ] Package update: when the change is major or breaking.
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
base-commit: 92214e5713f34069a1499f62478ae5856d6c91d4
