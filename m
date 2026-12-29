From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] treewide: fix meta.mainProgram values
Date: Tue, 29 Dec 2026 04:55:54 +0000
Message-ID: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229045554.gz6fNWsECY5qemY68vzXpouOJt7aRL4NeAdYZaQ54Ps@z>

Fix `meta.mainProgram` values tracked in #298509 so they point to installed executables, omit it where packages only provide multiple peer tools, and cover platform- or feature-dependent variants.

Note: `libgpg-error` is intentionally excluded because changing its `meta.mainProgram` changes `NIX_MAIN_PROGRAM` in the derivation environment and invalidates its large reverse-dependency closure (mass rebuild).

## Validation

```ShellSession
$ nix-instantiate --eval --strict --json --expr 'let p = import ./. {}; in { open-scq30 = p.open-scq30.meta.mainProgram; connmanMinimal = p.connmanMinimal.meta.mainProgram or null; ktls-utils = p.ktls-utils.meta.mainProgram or null; certi = p.certi.meta.mainProgram; }'
{"certi":"certi.py","connmanMinimal":"connmand","ktls-utils":"tlshd","open-scq30":"openscq30-gui"}
$ nixfmt --check $(git diff --name-only master...HEAD -- '*.nix')
$ nix-instantiate --parse $(git diff --name-only master...HEAD -- '*.nix') >/dev/null
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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

AI disclosure: pi (DeepSeek V4.1 Flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608806
base-commit: 7f945f577ade9e33d89e4d2b7a05e34c44f2d456
