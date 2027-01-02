From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/darwin: adapt for zstd being an llvm dependency
Date: Sat, 02 Jan 2027 13:30:59 +0000
Message-ID: <610564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610564
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102133059.2rN19PNVuW1unb7bKCRjQBvefbLTCPG0nqf5npV780I@z>

in #543183, we added support for zstd compression/decompression to llvm. as we did most of our testing on linux (only built/tested the first llvm set in stdenv on darwin >.>), we failed to account for the changes that would need to be made to darwin stdenv construction to account for zstd being added to the bootstrap (we assumed it was in there already, honestly). that has led to the darwin stdenv failing to build thanks to broken requisite checks, and presumably incomplete bootstrap tools.

accordingly, we fix that here, adding zstd to the `llvmToolsDeps` list, making it an allow requisite of the final stdenv, and making it available in the bootstrap tools.

note: we could have probably dropped this line as well: https://github.com/NixOS/nixpkgs/blob/3e842bf7b2e75d517d757df2810f6b5754e76507/pkgs/stdenv/darwin/default.nix#L607. however, we saw little reason to add a dependency to the bootstrap python if it wasn't needed. we can do that if that'd make sense, though.

thank you so so much to @winterqt, who tested building stdenv and the bootstrap tools test on aarch64-darwin <3

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/610564
base-commit: 3e842bf7b2e75d517d757df2810f6b5754e76507
