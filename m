From: "vendul0g" <vendul0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] autofirma: init at 1.9
Date: Wed, 16 Sep 2026 15:27:39 +0000
Message-ID: <563948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563948
X-GitHub-Login: vendul0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260916152739.Z1XQqLkAc3T5UTAwEmUbtyGAjjbYK4HUmBgYpOzEiYo@z>

## Description of changes

Adds `autofirma`, the desktop electronic signature client of the Spanish
Government (Cliente @firma suite). It is required to sign documents and complete
procedures with Spanish public administrations, most of which only accept
signatures performed with AutoFirma.

The package repackages the official Debian release binaries from
https://firmaelectronica.gob.es/Home/Descargas.html. The archive contains
binary JARs only (no native code), reflected in
`sourceProvenance = binaryBytecode`.

Packaging notes:

- The JARs look for NSS libraries under `/usr/lib/firefox*`; a small
  `runCommand` exposes nixpkgs' `nss`/`nspr` under that path inside a
  `buildFHSEnv` environment, so the JARs need no patching.
- AutoFirma must write `autofirma.pfx` next to its JARs, which is impossible
  in the read-only Nix store, so the wrapper copies the JARs to
  `~/.local/share/autofirma` on first run (re-copied when the package version
  changes).
- An extra `autofirma-setup` wrapper runs `AutoFirmaConfigurador` and installs
  the AutoFirma root certificate into every detected NSS database. This is
  required on NixOS, where Firefox keeps its profiles under
  `~/.config/mozilla/firefox/` instead of the `~/.mozilla/firefox/` path the
  configurator assumes; without it, Firefox rejects AutoFirma's secure
  WebSocket.
- Each upstream release is published under a versioned directory
  (`.../descargas-software/autofirma19/...`), which keeps the source URL stable
  and trackable. Older releases (≤ 1.8.3) live in unversioned URLs.

AI disclosure: this PR was prepared with the assistance of the opencode agent
(GLM-5.3). All changes were reviewed by the submitter, who ran and verified the
application, and validated with local builds, `passthru.tests`, treefmt and
`nixpkgs-vet`. The commit messages carry the required `Assisted-by:` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563948
base-commit: faa9f75f61999660bb508151f86dfa8868851d0c
