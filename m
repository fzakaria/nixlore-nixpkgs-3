From: "jeremy-albinet" <jeremy-albinet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moon: fix build with rust 1.100
Date: Mon, 28 Dec 2026 16:53:56 +0000
Message-ID: <608577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608577
X-GitHub-Login: jeremy-albinet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

moon 2.6.10 fails to build with rustc 1.100:

    Compiling git-url-parse v0.6.0
    error[E0038]: the trait `Parser` is not dyn compatible
       --> .../git-url-parse-0.6.0/src/types/spec.rs:374:10
    error: could not compile `git-url-parse` (lib) due to 6 previous errors

Fix from the open git-url-parse-rs upstream PR: https://github.com/tjtelan/git-url-parse-rs/pull/84.

moon dropped git-url-parse for gix, so moon 3.x will not need the patch.


## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608577
base-commit: 115ef020f42ed6b8b55ee317ee6f5144700d5aeb
