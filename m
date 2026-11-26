From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Thu, 26 Nov 2026 01:44:58 +0000
Message-ID: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126014458.m6Z6dA5aGFmjR7yH8qPA8ydKA4Pb-nh5LYniwznZk6g@z>

Depends on: https://github.com/NixOS/nixpkgs/pull/593344 & https://github.com/NixOS/nixpkgs/pull/593374

Draft until those are merged. Intention is to rebase & merge this when 3.0.0 final is out.

Unsure on dropping the Heroic specific comet, but it looks like they'll be kept up to date now. We can revert if that's not the case.

Changelog: https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/tag/v3.0.0-beta.3
Diff: https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/compare/v2.22.4...v3.0.0-beta.3

- New support added for itch.io & Steam with `butler` and `aurelia` respectively.

In my testing, all is good. However, something to take note of is Steam games through Heroic do not use umu, so I've taken the common Wine deps from Lutris and added them to the wrapper. When you don't have Steam running, Heroic automatically defaults to 'Auto (No Steam)', so it tries to launch games without it. That's where I noticed errors of missing FreeType & GnuTLS. My understanding so far is just keep Steam running if you want to play them through Heroic as the autodetection is weird and you're seamlessly crossing between 'host' and 'Steam runtime container' without knowing it.

Steam & Itch games work, Zoom games do not, but that's a preexisting issue. Everything else is working, as far as I can tell.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/593389
base-commit: 232acd26611256edb6500593680f7ed968b21c51
