From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oelint-adv: 9.14.2 -> 9.16.0
Date: Sun, 13 Dec 2026 23:35:31 +0000
Message-ID: <602119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602119
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213233531.jcFy5_CGzIAhjYldkJq7R5rHM40inHgtI6J2Bhpb-ik@z>

Changelogs:
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.3
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.0
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.1
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.15.2
- https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.16.0

oelint-adv 9.14.3 is a bug-fix release: `oelint.vars.multilineident` now handles quotation, and `oelint.vars.dependsclass` allows native dependencies in nativesdk recipes.

oelint-adv 9.15.0 adds the `oelint.vars.featurescheck` rule. It flags plain assignments to `*_FEATURES` check variables. The rule is inactive by default.

oelint-adv 9.15.1 and 9.15.2 relax two rules: `task.network` accepts the new boolean flags, and `oelint.vars.valuequoted` accepts unquoted `True` and `False` values.

oelint-adv 9.16.0:
- adds the `oelint.vars.srcuridestsuffix` rule (active, whinlatter and later): it flags a hardcoded `git` destsuffix in git/gitsm `SRC_URI` entries;
- makes `oelint.vars.multilineident` require one common indent for all lines of a multiline assignment;
- adds the `oelint.vars.multilinequote` rule (inactive by default);
- checks `S_<suffix>` variables in `oelint.vars.unpackdir`;
- reduces false positives in `oelint.vars.inheritlast` and `oelint.vars.specific`;
- requires `oelint-parser ~= 8.14` (nixpkgs has 8.14.0 since #604111). The `oelint-data >= 1.7.0` requirement did not change.

This PR was prepared with AI assistance (Claude Code). I reviewed the changes and the test results. Tested on x86_64-linux only.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602119
base-commit: 19018f724dbbab0edd2efd77ad9a5e85439554a9
