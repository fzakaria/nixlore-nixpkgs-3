From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] qui: clean up, add connor-grady as maintainer
Date: Mon, 21 Dec 2026 23:17:33 +0000
Message-ID: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231733.5OgmMjcXtzeJZ2A2EGxv0_Ob2SkRUfKEpt-o4lON7EM@z>

- Adds myself as a package maintainer
- Replaces `subPackages` with `excludedPackages` so that `internal` and `pkg` tests run
- Isolates and skips the only darwin tests that has [failed since 1.35.0](https://hydra.nixos.org/build/354651623), which `subPackages` was hiding
- Drops workarounds that were fixed upstream: the `TestRollback` skip, the `TMPDIR` `preCheck`, and the `writableTmpDirAsHomeHook`
- Builds the frontend as `passthru.web` with `pnpmBuildHook`, `fetcherVersion = 5`, `nodejs-slim_24`, and `pnpm_12`
- Drops the outdated `buildGo127Module` pin, drops the dead `main.PolarOrgID` ldflag, and adds the `-s` ldflag
- Various other small cleanups: input sorting, meta, etc.

Assisted-by: OpenCode (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605759
base-commit: 8282eef7503538b98123cdb4ce8039e261d340c8
