From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kodi: 21.2 -> 22.0
Date: Wed, 25 Nov 2026 07:58:47 +0000
Message-ID: <592915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125075847.Pvi-Zfiq5J2ORcTN7P1y3KjJVOGMXrwfaocl8U1JGhU@z>

## Things done

This is a continuation of @aanderse's work in https://github.com/NixOS/nixpkgs/pull/450717, taking us all the way to Kodi 22.0rc2.

- It's not a blocker, but it would also be nice to land this taglib update: <https://github.com/NixOS/nixpkgs/pull/519041#pullrequestreview-6053385377>
- `ffmpeg` bumped from `6` to ~`7`~ ~`8`~ `9`: <https://kodi.tv/article/kodi-22-piers-rc-1/>
- [pcre-cpp has been dropped](https://github.com/xbmc/xbmc/pull/24128)
- [added exif2 as dependency](https://github.com/xbmc/xbmc/pull/24109)
- [replaced rapidjson with nlohmann_json](https://github.com/xbmc/xbmc/pull/26612)
- Various components now require meson/ninja, and the capitalization of their corresponding `*_URL` variables changed, such as `-Dlibdvdcss_URL` -> `-DLIBDVDCSS_URL`. For example, here's what happened with libdvdcss: https://github.com/xbmc/xbmc/commit/9370ea763c1cd2d47f85be897dee2bb1750115a2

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592915
base-commit: 4f97322be813edbe52ff87f9fd68d75ca1f19bbe
