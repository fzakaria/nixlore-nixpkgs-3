From: "Luvrok" <Luvrok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode-desktop: pin browser and office engine trust hashes on Linux
Date: Thu, 31 Dec 2026 12:01:21 +0000
Message-ID: <609798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609798
X-GitHub-Login: Luvrok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231120121.Ze6f8FB1S7Mmf4_-WLbdbbwE422tBXCcbPzpfRT7ulA@z>

## Description of changes

The browser/office engine does not work: the build doesn't set the trust env vars, without which the browser is disabled in opencode-desktop.

Added three env vars with hashes to `opencode-desktop/package.nix` for x86_64 and aarch64 Linux; macOS and Windows don't need them.

The hashes come from the official opencode.ai indexes (for 2.7.0: `158.0.7-77`, `ENGINE_REVISION = 77`, and `0.5.1-15`, `OFFICE_ENGINE_REVISION = 15`):

- https://opencode.ai/update/api/latest/browser-engine/opencode
- https://opencode.ai/update/api/latest/office-engine/opencode

When bumping opencode, the hashes must be bumped together with the engine revisions. In a checkout of the opencode tag, run:

```sh
OPENCODE_CHANNEL=latest bash .github/release/engine-feed.sh --resolve-linux-pins x64
OPENCODE_CHANNEL=latest bash .github/release/engine-feed.sh --resolve-linux-pins arm64
```

The script reads `ENGINE_REVISION` / `OFFICE_ENGINE_REVISION` from the opencode sources and the engine versions from `Cargo.lock`, and prints `browser_wrapper_sha256`, `browser_cef_sha256` and `office_sha256` for the env vars. Older revisions can be found in `metadata.history` of both indexes.

Built and ran with a local override on 2.7.0; the browser works.

Discussed in #609510; the author of that PR suggested opening a separate PR for this.

AI assistance: used opencode/DeepSeek V4.1 Flash 1214 for the code; checked the hashes myself. The text was written by me in Russian and machine-translated.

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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609798
base-commit: f757402e8e788b1244ece4473d52876e97bb2e1f
