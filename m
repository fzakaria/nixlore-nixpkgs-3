From: "wwinnett" <wwinnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] skani: init at 0.4.0
Date: Sat, 19 Dec 2026 02:25:56 +0000
Message-ID: <604484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604484
X-GitHub-Login: wwinnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219022556.9-Ma8V1GsCGtSW6CwXlekbGDXXilJZ_iRnT0192FSfI@z>

This package provides a convenient bridge to Nix for those performing genomic research or analysis using the tool skani: a fast average nucleotide identity (ANI) calculator for bacterial genomes, MAGs, and contigs.
The current homepage on github: [bluenote-1577/skani](https://github.com/bluenote-1577/skani)
The current Rust crate page: [skani](https://lib.rs/crates/skani)

For testing:
```bash
nix-build -A skani
SRC=$(nix-build -A skani.src --no-out-link)
./result/bin/skani dist $SRC/test_files/e.coli-EC590.fasta $SRC/test_files/e.coli-K12.fasta
```
This test uses test E. coli. files from the skani repository itself. Reviewers should get approximately 99% ANI, with an aligned fraction of about 92%.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604484
base-commit: 37dcf4e06231f0c00cc582e716d692ba19ae4ec1
