From: "sterfield" <sterfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logseq_2: fix CLI failing to start db worker
Date: Wed, 30 Dec 2026 21:05:08 +0000
Message-ID: <609573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609573
X-GitHub-Login: sterfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6) for the change and the testing part.

Logseq CLI (`logseq-cli.js`) is using `db-worker-node.js` next to itself. That file is built in two phases : first, in `static` folder where it's compiled, then bundled in `static/js` with its libs (`chrono-node`, `jszip` and others). Calling directly the "unfinished" worker under `static` will make the CLI crash, as `chrono-node` lib is absent.
[Upstream code calls the CLI script in `js` folder.](https://github.com/logseq/logseq/blob/2.0.2/src/electron/electron/core.cljs#L359-L363)

This PR fixes this by calling the correctly bundled worker in the `js` folder.

You can replicate the error by upserting a page in a graph: 
```
logseq graph create -g test
logseq upsert page -g test --page "test"
```
This will throw an error `Error (server-start-failed): Worker exited before becoming ready`

## Things done

Only changing the install phase by pointing the CLI `makeWrapper` to the correct folder

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/609573
base-commit: 4a0394fea84e500f1404b9d951224f9dcd44822c
