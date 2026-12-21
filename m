From: "gs-101" <gs-101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/zotero-translation-server: init module
Date: Mon, 21 Dec 2026 20:31:25 +0000
Message-ID: <605698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605698
X-GitHub-Login: gs-101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221203125.vYSZ20pzaYFkTB0UD3wPRNPNPvlEx6K0lC1YSVhjv04@z>

This PR adds a NixOS module for [zotero-translation-server](https://github.com/zotero/translation-server).

The reason for this that I was getting tired of Zotero on my configuration. It's way too havey for what I want it for now, which is spewing BibLaTeX for everything that I pass to it. I have a home server now, so one way of replacing it is hosting the translation server and making requests to it:
```bash
# URL.
xh -b --raw 'https://github.com/quarto-dev/quarto-cli' https://cite.gs-101.dev/web single==1 Content-Type:text/plain | xh -b https://cite.gs-101.dev/export format==biblatex

# ISBN.
xh -b --raw '978-85-430-0478-5' https://cite.gs-101.dev/search Content-Type:text/plain | xh -b https://cite.gs-101.dev/export format==biblatex
```
I also had to update the package so it doesn't break with Node 24:

https://github.com/zotero/translation-server/compare/cf96d57f4e2af66fee7df9bad00681b3f4ac7d77...dc641b4e03bd0ac9060ece42e4b823301475afbd

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [X] [Package tests] at `passthru.tests`.
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [X] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605698
base-commit: e3525b35695bed1a44075bf32cb6a9cbfc4cdff9
