From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.aiohttp-remotes: 1.3.0 -> 1.4.0
Date: Sat, 21 Nov 2026 20:53:07 +0000
Message-ID: <591462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591462
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121205307.AA9sXRWsxvuVsUoXGNEI6C9zdaYhHR3igitvCw--H3U@z>

## Description

Update `aiohttp-remotes` to version 1.4.0.

This update fixes a build failure on Hydra (ZHF). The previous tests `test_basic_auth_ok` and `test_basic_auth_wrong_creds` failed because `aiohttp` 3.14 marks `aiohttp.BasicAuth` as deprecated and upstream treats all warnings as errors.

Version 1.4.0 fixes the problem and brings further improvements:

* Passwords containing colons are supported by `BasicAuth`.
* Duplicate log output for `UntrustedIP` is prevented.
* Python 3.9 and 3.10 are no longer supported; Python 3.14 and 3.15 are added.
* `typing-extensions` was removed as a runtime dependency.

Related to ZHF: #584347

## Test results

```
x86_64-linux    python313Packages.aiohttp-remotes        66 passed, 10 xfailed
x86_64-linux    python314Packages.aiohttp-remotes        66 passed, 10 xfailed
aarch64-darwin  python313Packages.aiohttp-remotes        66 passed, 10 xfailed
aarch64-darwin  python314Packages.aiohttp-remotes        66 passed, 10 xfailed
```

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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

AI disclosure: AI assistance was used in investigating and creating this fix. The bug analysis, the changes and the test results were reviewed.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591462
base-commit: 237243f9ec85d7912548d6419127433a1f81afc8
