From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Wed, 04 Nov 2026 00:25:39 +0000
Message-ID: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104002539.UXbDYsI9YC2MJzmkkB0o736yD8DBRiIa-kKr57ybcY0@z>

Adds [hassette](https://github.com/NodeJSmith/hassette), an async framework for
building Home Assistant automations:

- `python3Packages.hassette`, `hassette-client` and `hassette-wire` at 0.70.0.
  The three are released in lockstep from one repository and `hassette-client`
  pins `hassette-wire` exactly; the satellite builds are the `client/` and
  `wire/` subdirectories of the same checkout.
- `python3Packages.fair-async-rlock` at 1.0.7, a dependency of `hassette` that
  nixpkgs does not carry. Upstream publishes no tags, so it pins the commit
  `setup.py` reports as 1.0.7; asked for tags in
  [FairAsyncRLock#31](https://github.com/Joshuaalbert/FairAsyncRLock/issues/31).
- `home-assistant-custom-components.hassette` at 0.10.0, the integration that
  exposes a hassette instance's apps and devices to Home Assistant. Its suite
  runs against the in-tree `pytest-homeassistant`: 294 tests, 99.4 % coverage.
  The manifest pins `hassette-client==0.68.0`, but the two release independently
  and nixpkgs ships the newer client, so the version requirement is ignored
  rather than patched and the upstream test asserting the manifest pin equals
  the installed client is disabled.

`hassette` relaxes the upstream `cyclopts < 5.6` cap: nixpkgs ships 5.7.6, which
the framework works with. Its test suite runs four xdist workers with a
per-test timeout, as upstream's `noxfile.py` does.

Targets `staging` because `hassette` 0.70 requires `uvicorn[standard] >= 0.52.1`
for a WebSocket 401 fix, and that floor is only met on `staging` (0.54.0);
`master` still has 0.51.0. No uvicorn bump is included — the packages are inits
only.

The framework's own suite runs too: 9893 passed, 5 skipped, 2 xfailed. The
codegen tool the generating and parity tests import is put on `PYTHONPATH`;
what is excluded is repo tooling only — tests that shell out to `uv`, `gh` or
`pyright`, or need the npm-built SPA, Docker or mkdocs. The `uvicorn[standard]`
extras come from `uvicorn.optional-dependencies.standard`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]: AI assistance disclosure is in the PR body and in the commit trailer.
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Maintainer

- [x] I am a maintainer of the packages I'm adding or updating.

AI assistance: the derivations were drafted with `pi` and updated for 0.70.0 /
0.10.0 with `pi`, then built and tested locally before submission.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582923
base-commit: f4da931dbb8b662b4b135f6b9d9cc13561a9e4a1
