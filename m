From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildNimPackage, buildNimSbom: use lib.extendMkDerivation
Date: Tue, 08 Sep 2026 13:09:19 +0000
Message-ID: <561257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561257
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908130919.jIxA0COFb8vQE63ALk5KlfjqO6nLuRcEhSDqe2rHWBc@z>

Converts `buildNimPackage` & `buildNimSbom` to use `lib.extendMkDerivation` which is useful for better overridability & consistency.

Ref: https://github.com/NixOS/nixpkgs/issues/460877 & https://github.com/NixOS/nixpkgs/issues/489490

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (`nix build -f . nim_lk mosdepth --system "aarch64-linux"`)
  - [x] aarch64-darwin (`nix build -f . nim_lk`)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (`nixpkgs-review -- rev HEAD --systems "aarch64-linux darwin" --tests`)
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (`nix-build --attr tests.writers`)
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561257
base-commit: cc7acd8344cbdaef5c20354193f5224ac5cbffe2
