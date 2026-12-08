From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] {make-tarball.nix,nixos/channel}: group similar files in the tarballs
Date: Tue, 08 Dec 2026 18:46:36 +0000
Message-ID: <599530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599530
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208184636.IlwotCkP9R7KnYUA8gc4M4Hl0MsVsRoMQjK7SoQMRsc@z>

Compression works best when similar files are close together, but using --sort=name keeps lockfiles too far apart for deduplication.

Change the generation of tarballs to sort files in the following order:

1. All directories
2. Non-nix files, sorted by file extension, then by basename, then by path
3. Nix files, sorted by full path

Also give zstd a 128 MiB window (`--long=27`), up from 8 MiB. That is the largest window decoders accept without extra options, so plain `zstd -d`, `tar --zstd` and Nix itself still unpack the tarballs.

Comparing the size of the tarballs before and after this commit:
```console
$ # Before
$ stat -c %s /nix/store/ids2fs2jrsa16smkx3zscid31dqz9yl6-nixpkgs-tarball-27.05pre20261208.4f94d7619fd4/tarballs/*.tar.zst
40822418
$ stat -c %s /nix/store/ids2fs2jrsa16smkx3zscid31dqz9yl6-nixpkgs-tarball-27.05pre20261208.4f94d7619fd4/tarballs/*.tar.xz
40790932
$ # After
$ stat -c %s /nix/store/irnhr2iw3b0x81f5x5q9s65cgcfpm7sr-nixpkgs-tarball-27.05pre20261214.584ea950ed1f/tarballs/*.tar.zst
37444259
$ stat -c %s /nix/store/irnhr2iw3b0x81f5x5q9s65cgcfpm7sr-nixpkgs-tarball-27.05pre20261214.584ea950ed1f/tarballs/*.tar.xz
38583648
```
So the `.tar.zstd` tarball went from `40822418 -> 37444259` bytes (-8.28%), and the `.tar.xz` one went from `40790932 -> 38583648` bytes (-5.41%).

Part of https://github.com/NixOS/nixpkgs/issues/327064

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599530
base-commit: a8330cb8f5d1139d081a9e3079219baa05b2502e
