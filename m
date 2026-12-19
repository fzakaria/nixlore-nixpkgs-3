From: "iceyio" <iceyio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ryzen-power-manager: init at 2.3.1, nixos/ryzen-power-manager: init
Date: Sat, 19 Dec 2026 16:27:56 +0000
Message-ID: <604720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604720
X-GitHub-Login: iceyio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219162756.y875sfvd-0pkhw7bfKfWAYoXEtXrdw26tOfImSP0alA@z>

[ryzen power manager](https://github.com/iceyio/ryzen-power-manager) is a utility for linux with AMD Ryzen CPU/mobile APU on laptops. This utilizes ryzenadj and has a daemon for profiles/auto switches, cli, tray and GUI.

The module services.ryzen-power-manager enables tdpd, polkit, config, adds iomem=relaxed (optional) and starts the tray.

I am the author and the maintainer, this project and pr was also done with AI assistance (Claude Opus 5.5 and Gemini 4 Neon). Ive also reviewed the diffs and were checked in github actions, cargo tests and manual build and vm tests.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604720
base-commit: 0e8817abfe55ec40e7e4008d543f829bd82de9f1
