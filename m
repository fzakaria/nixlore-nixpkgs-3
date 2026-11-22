From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/24] python3Packages.pylsqpack: 0.3.24 -> 1.1.1; python3Packages.aioquic: 1.3.0 -> 1.9.0
Date: Sun, 22 Nov 2026 08:01:31 +0000
Message-ID: <591631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591631
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122080131.1BSvEnkV3q4SVXnmB_oRGX25Pqa1UItGZNXTJVNlI48@z>

Update pylsqpack to latest release https://github.com/aiortc/pylsqpack/tags

This will unblock updating aioquick to version 1.8.0 https://github.com/aiortc/aioquic/tags which requires pylsqpack 1.1.1 https://github.com/aiortc/aioquic/blob/ff5a337c3a5cb50c8d85e2d2f6fe25ef235a966d/pyproject.toml#L31. When aioquick is updated, we will be able to unblock updating mitmproxy in nixpkgs as upstream just merged a PR to update aioquic to that version https://github.com/mitmproxy/mitmproxy/pull/8593

For tests, the only dependency of pylsqpack I could grep is aioquic.

EDIT: seeing the message from `nixpkgs-branch-check` I suppose my grep was not good enough :( I never got in this situation though. What's the best course of action? Just targeting staging?

EDIT2: I think it's fine as-is. At least previous PRs for this package were also rebuilding [160+ packages](https://github.com/NixOS/nixpkgs/pull/407063) and it was accepted.

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/591631
base-commit: 7af14eff1d548c0606f5a80f45706c8385ec4193
