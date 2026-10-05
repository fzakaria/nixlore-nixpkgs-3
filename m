From: "divyacote" <divyacote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tastytrade: init at 0.83.0
Date: Mon, 05 Oct 2026 19:39:01 +0000
Message-ID: <570601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570601
X-GitHub-Login: divyacote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005193901.RAUwo7CUcrZiPG2U541EzWGNpJLoLdItwXinIXaNwcg@z>

Adds [tastytrade](https://tastytrade.com), the desktop trading platform (stocks, options, futures), packaged from the vendor's official AppImage.

Notes for reviewers:
- Unfree, binary-only Electron 45 app, wrapped with `appimageTools.wrapType2`.
- `libnotify` is added to the runtime env: Electron loads it at runtime for desktop notifications.
- The desktop entry drops the `--no-sandbox` flag electron-builder adds to every AppImage; the app runs fine with Chromium's sandbox on.
- The built-in auto-updater stays inactive (`APPIMAGE` is unset), so the app never tries to replace itself.
- `passthru.updateScript` reads the vendor's `latest-linux.yml` feed, which carries both version and sha512, so an update needs no download. Tested by rolling back to a fake older version.

Tested 0.83.0 on NixOS 26.05 (Wayland): login, positions and charts. The earlier 0.59.0 and 0.60.0 builds were also tested on Fedora with Nix (login and trading workflows; software rendering there, as expected without nixGL).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI disclosure

The package, both commits and this description were drafted with Claude Code (Claude Opus 5.5). I reviewed the changes, built the package and tested it myself; both commits carry an `Assisted-by:` trailer. The later update to 0.83.0 was made with the package's update script, again with guidance from Claude Code.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570601
base-commit: 61e4f06e49c563e859ec5eecbf1472d7a331b4a7
