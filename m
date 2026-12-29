From: "telans" <telans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] shoko: 5.3.3 -> 6.0.1; shoko-webui: 2.5.9 -> 2.6.1; luarenamer: 5.10.1 -> 6.4.4+abstr.6.0.1
Date: Tue, 29 Dec 2026 11:50:15 +0000
Message-ID: <608900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229115015.MKlHTzB-pZzIWBdLFXZ5SNOWTTbGw85tDIFyFZBKMbw@z>

This updates shoko to 6.0.1, which required a few changes in the service and surrounding packages.

There are breaking changes necessitating a changelog entry:
 - One-way database migration.
 - Plugins from 5.x must be removed/updated before the server is willing to start on 6.x (the webui instructs to do this upon upgrading).
 - TMDB and WebAOM are no longer bundled with the server.

If you want PRs for the other plugins I can do that.

Disclosure:
 - I used Claude Opus 5.6 to help write the changes and build a test setup. I reviewed everything myself.
 - NixOS tests and nixpkgs-review passed on x86-64. Verified with a migration of my 5.x library including installing plugins.

This PR makes shoko in https://github.com/NixOS/nixpkgs/issues/593430 complete. .NET 8/9 is no longer used.
Does not impact shoko in https://github.com/NixOS/nixpkgs/issues/578375.

On a side note, https://github.com/NixOS/nixpkgs/pull/480118 is out of date at present. I'm happy to supersede it if wanted in another PR, but my thoughts were the plugin should lie under jellyfin rather than shoko. I'm not entirely sure w.r.t a service's plugin installing files into another package. Pointers here would be useful, thanks.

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
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608900
base-commit: 97407c04d767700ce50da47c0675fb90f1d03476
