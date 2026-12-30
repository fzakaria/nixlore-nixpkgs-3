From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python312: fix doc build with docutils >= 0.22 and Sphinx 9.1
Date: Wed, 30 Dec 2026 13:57:47 +0000
Message-ID: <609443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609443
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the `python312.doc` build failure with `docutils >= 0.22` and `Sphinx 9.1`:

1. Removes the legacy `docutils` enum converter monkey-patch in `Doc/tools/extensions/pyspecific.py`, which fails with `TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'` under `docutils >= 0.22` (see python/cpython#139257 and python/cpython#142056).
2. Falls back to `rendered['fragment']` in `Doc/tools/extensions/glossary_search.py` since Sphinx 9.1 removed `html_body` from `render_partial()`.

The patch is applied only in `passthru.doc` for `pythonVersion == "3.12"`, so other Python versions and the interpreter build itself are unaffected.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] `nix build -f . python312.doc --no-link` succeeds.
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609443
base-commit: 4dd9ef111f092c2cb3958403f88637a9996b1529
