From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] docbook-xsl-{nons,ns}: migrate to by-name, convert hashes to SRI, inline suffixes
Date: Thu, 24 Dec 2026 15:35:53 +0000
Message-ID: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224153553.s6cASdSm0-dGD7cQFDkQpwMu-Wd8mt8n_-qeSDQVYYU@z>

Migrates `docbook-xsl-nons` and `docbook-xsl-ns` from `pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix` and `pkgs/top-level/all-packages.nix` into `pkgs/by-name/do/docbook-xsl-nons/` and `pkgs/by-name/do/docbook-xsl-ns/`.

- Split the shared `common` builder into standalone `stdenv.mkDerivation` definitions using `finalAttrs` and `strictDeps = true`.
- Converted legacy base32 `sha256` hashes to SRI `hash` attributes and removed `suffix` / `legacySuffix` indirections across both `package.nix` files and `catalog-legacy-uris.patch`.
- Inlined the `docbook-xsl-nons` and `docbook-xsl-ns` paths, symlinks, and `passthru.dbtoepub` scripts.
- Note: compared to the previous `default.nix`, `preFixup` (`chmod a-x` on `dbtoepub` and `pdf2index`) and `passthru.pdf2index` are not present in the split derivations.

Assisted-by: Gemini 4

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606956
base-commit: 25a2789b583b285ec8d466e7627b4f17bca2280c
