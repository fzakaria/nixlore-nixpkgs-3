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
Message-ID: <20261229115015.mII3VCkKij3d9xowF_qHHezaVNkkRFYtdEjw-9a5yRA@z>

This updates shoko to 6.0.1, which required a few changes in the service and surrounding packages:
 - 4a3587f0974e1d7340c9afb5d548c5ff89c62703: The bot was trying to update shoko to development tags, and now does stable (the releases) only. I'm unsure if you want dev tags, but I've assumed not.
 - 8ba4c7bd6291844a1bc7828eef462b7f6d099d79: The update bot for shoko-webui wasn't firing due to a typo. The regex is updated to match shoko.
 - f73cd113b513326680ecab6657a9c8bf39e5ac4e: The actual shoko bump, including the move to .NET 10. A `--no-build` dotnet publish was rebuilding some files, so the upstream patch fixing this is included (https://github.com/ShokoAnime/ShokoServer/commit/7d7d7bbe362189e17c7235738c3a21a521e41413). It should be able to be dropped on the next bump.
 - bd76bbacdb07a4e105fe3e685405baa07e6da7eb: Bumps shoko-webui. Rebases the no-commit-hash patch, and the new substitution stops the webui from thinking it's the dev release and prompting an update. This could be folded into the patch but separate it keeps the patch a plain diff.
 - ece2e9b35941ef5b213a34239912bcc79728d2d9: Bumps lua-renamer for the new shoko version with .NET 10. Upstream now tags with the abstraction version, but shoko was seeing that and assuming the dev version so preConfigure drops `\+.*`. The nozip patch is not required, the relevant code was removed upstream. See https://github.com/Mik1ll/LuaRenamer/commit/b93a22ba135fdcac6e229a85dcb75025ec26b67a & https://github.com/Mik1ll/LuaRenamer/commit/376888ac83a930b059083c47d24b2b2c59576198
 - eed5816dd5b29e13ae8ef32b4548dcdb43ec9f46: Shoko now uses its own plugin manager, so the package now only replaces files linked into the store rather than deleting all plugins. Plugins through the shoko service have a `.pinned` file with them to prevent shoko from attempting to auto-update them. A test is added to maintain a writable plugin location (was ro before when plugins were declared).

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
