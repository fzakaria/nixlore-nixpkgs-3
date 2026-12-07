From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/77] Nixos/system: make tmpfiles generation backend switchable; Nixos/system: added tmpfiles generator seedfiles; nixos/tests: tmpfiles switchable behaviour test; seedfiles: added passthru tests to verify tmpfiles generation behaviour
Date: Mon, 07 Dec 2026 12:51:02 +0000
Message-ID: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207125102.v1XEmxMXcy7Iv6fesGjHRloAdDDwTV5fgQslLL7atCE@z>

## Things done
### I've added optional behavior the tempfiles generation unit through:
```nix
system.tmpfiles.<name>.enable = true;
```
The default is `system.tmpfiles.systemd.enable=true`.

### added new tempfiles generation backend through
`/nixos/modules/system/boot/tmpfiles/seedfiles.nix`
this tempfiles generation backend also inclues the new option
```nix
system.tmpfiles.seedfiles.enable = true;
```
### added NixosTests
to
```sh
/nixos/tests/all-tests.nix
/nixos/tests/tmpfiles.nix
```
### Added notes to `rl-2705.section.md

## Additional Notes **Vision Statement**
I noticed that in other Nix-based operating systems—such as `finix`, for example—the generation of temporary files can only be handled via the `systemd-tmpfiles` generator. I wanted to change that. Essentially, this new option allows anyone to plug in their own backend for generating temporary files.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/598753
base-commit: ffa100009db302ee9e60a2e2ae82e1816af9f976
