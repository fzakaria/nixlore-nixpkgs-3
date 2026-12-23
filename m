From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:08:11 +0000
Message-ID: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223160811.cHJ1Bn6-Nx8gUTJsQWkzR0S1c6790jdesyCBX3sW5SQ@z>

This was a real slog, some of this stuff could be broken out into separate PRs but they would need to be merged first. Since it was all relevant directly to music-assistant I kept it here. Happy to break out/change whatever LMK. I've noted on the patches where I used LLM-assistance, I have reviewed the changes and understand them.

- airplay-cli: 0.5.19 -> 0.5.29
- python3Packages.pyamplipi: init at 0.4.12
- python3Packages.aioaudiobookshelf: 0.1.25 -> 0.2.2
- python3Packages.alexapy: 1.35.0 -> 1.40.1
- python3Packages.pywiim: 3.0.2 -> 3.0.17
- python3Packages.radios_0: init at 0.3.2
- python3Packages.aiolibdatachannel: init at 2026-12-20
- python3Packages.aiosendspin: 11.0.0 -> 14.0.0
- python3Packages.aiosendspin-mpris: 2.1.1 -> 3.0.0
- python3Packages.sendspin: patch to support aiosendspin 12+
- toothspin: 0.7.1 -> 0.8.0
- ledfx: remove aiosendspin
- music-assistant: update providers
- music-assistant: 2.10.16 -> 2.11.1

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606534
base-commit: aab97139d42162c4f883fdab1618bb3cb7e2b3c8
