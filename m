From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] excalidraw-cli: 0.2.0 -> 1.4.0
Date: Tue, 15 Dec 2026 07:41:49 +0000
Message-ID: <602668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602668
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update `excalidraw-cli`: `0.2.0` -> `1.4.0`
- Track latest version and commit via npm registry (`gitHead`) instead of GitHub releases (https://github.com/excalidraw/cli/issues/15)

Fix: https://nixpkgs-update-logs.nixos.org/excalidraw-cli/2026-12-13.log
Diff: https://github.com/excalidraw/cli/compare/v0.2.0...a17ec1f9d1ad16004acd320cf81422f7138a4a36

Local verification on `aarch64-darwin`:
- `nix-build -A excalidraw-cli`: passed (89/89 active `pnpm test` passed, 2 skipped, `versionCheckHook` passed)
- `./result/bin/excalidraw --version` / `--help`: printed `1.4.0` and CLI usage
- `excalidraw-cli.updateScript`: built (`ShellCheck-0.11.0` passed) and exited `0` against `https://registry.npmjs.org/@excalidraw/cli/latest`
- `nixfmt --check pkgs/by-name/ex/excalidraw-cli/package.nix`: passed
- `nixpkgs-review wip --no-shell`: built `excalidraw-cli` (1 built, 0 failed)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602668
base-commit: 3f2a3c631bbc45e343b3a545da047df7f8337ea0
