From: "yogsagot" <yogsagot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] navigator-fm: init at 0.0.5
Date: Wed, 23 Dec 2026 13:59:47 +0000
Message-ID: <606417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606417
X-GitHub-Login: yogsagot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223135947.4CHSef3jGnmZ5O5xN4JKTIstj2c8zTetthUw_Zg7_bI@z>

Navigator is a recreation of classic DOS Navigator two-panel file manager written in Python for modern ANSI terminals. It is not based on original open-sourced RITLabs source code, but I've tried to recreate original look-and-feel as faithful as possible. Thou it's capabilities already exceeds original DOS Navigator: full support for UTF-8 (including NerdFonts), linux-specific functionality such as symlinks, file attributes, SSH connections and so on. Plugin system that expand functionality, such as S3/SMB connections, package lists, games other that Tetris etc.

Home page: https://navigatorfm.org/

This project is written with AI assistance (Claude Opus 5.5). I designed the base architecture and wrote design documents, LLM then executed them step-by-step in course of around 4 months so I was monitoring every building step. So yes, application itself is AI-written thou I was monitoring the source code and checked it's functionality on every step. Frankly I'm already using this application in my everyday work both on localhost and on servers for file operations and config editing so I completely abandoned Midnight Commander. Thou I can admit I could not test all the edge cases suck as package list on distributions other that Ubuntu and language translations other that English/Latvian/Russian that I'm fluent in.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606417
base-commit: 2102c4febba858840fe3ad1008b7a05034c05410
