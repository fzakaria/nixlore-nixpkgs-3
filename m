From: "kshg9" <kshg9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] searxng: 0-unstable-2026-10-25 -> 0-unstable-2026-12-12
Date: Sun, 13 Dec 2026 19:09:03 +0000
Message-ID: <601973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601973
X-GitHub-Login: kshg9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213190903.qMWv-bt0o6bkEGjIk5O-9rCMJMH4DMEJTP5jlpw_BDk@z>

Bump `searxng` from `0-unstable-2026-10-25` to `0-unstable-2026-12-12` (upstream: https://github.com/searxng/searxng/tree/24d2ed53d4df3d2693700beae5c2db3a610e67e3)
Upstream's `requirements.txt` now pins `babel==2.19.0`, `python-dateutil==3.0.0` and `markdown-it-py==4.3.0`, which are ahead of nixpkgs (`2.18.0` / `2.9.0.post0` / `4.2.0`). This made the build fail in the `postInstall`.

- Relaxed those three requirements in `postPatch`, following the existing pattern for certifi / lxml / curl_cffi / msgspec / typer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/601973
base-commit: baf6f9f876a0fa204b028434280bf5b20dab21b2
