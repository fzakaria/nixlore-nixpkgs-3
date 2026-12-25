From: "Shrub24" <Shrub24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] bifrost: 2.8.0 -> 2.9.2, add passthru.buildPlugin
Date: Fri, 25 Dec 2026 16:22:08 +0000
Message-ID: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225162208.RxYMqEMcXPLjdqaQceBt5kzrgpN-sTaiug61IRm7PjU@z>

Update bifrost from 2.8.0 to 2.9.2.

Changelog: https://github.com/maximhq/bifrost/releases/tag/transports/v2.9.2
Diff: https://github.com/maximhq/bifrost/compare/transports/v2.8.0...transports/v2.9.2

While doing the update I also cleaned up how the package is built. It no longer needs the `postPatch` that rewrote `go.mod` to point at the sibling modules in the repo — the published versions resolve fine through the vendor fetcher — and the `pkg-config`/`sqlite` inputs were unused (the sqlite driver ships its own amalgamation), so those go too. The version ldflag also gets the `v` prefix upstream uses.

The update script now refreshes the UI's `npmDepsHash` too (`--subpackage ui`), so version bumps don't need a manual fixup there.

Finally, this adds `passthru.buildPlugin` for building bifrost plugins. Go only loads a plugin if the packages it shares with the host were built identically, so a plugin has to be compiled inside the host's module using its vendored dependencies; the plugin's own `go.mod`/`go.sum` are dropped. The result is installed as `lib/bifrost/<pname>.so`. The NixOS test builds upstream's hello-world example this way and checks that its hook actually runs.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/607281
base-commit: de4c2f536a9fa8e7afc2733778ed74ca850fb74e
