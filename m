From: "achimcc" <achimcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tetragon: build with -trimpath to drop runtime reference to go
Date: Tue, 15 Sep 2026 15:49:59 +0000
Message-ID: <563616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563616
X-GitHub-Login: achimcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915154959.nI_l_53G3VLtZRpm8Nx0GjcoqotdjuceSicMHx-Ip0M@z>

`tetragon` is built with `stdenv.mkDerivation` and `make`, without `-trimpath`, so the GOROOT store path is embedded in `bin/tetragon` and `bin/tetra` and the whole Go toolchain becomes a runtime dependency. Go is not needed at runtime; the BPF objects are shipped prebuilt.

This sets `GOFLAGS = "-trimpath"` (the same flag `buildGoModule` uses) and adds `disallowedReferences = [ go ]` so the reference cannot come back unnoticed.

Measured on x86_64-linux (nixpkgs master `16309f5cc`, tetragon 1.7.1):

| | closure | contains `go-1.26.7` |
|---|---|---|
| before | 506.5 MiB | yes (257.3 MiB) |
| after | 251.8 MiB | no |

Grepping both binaries for the store hash of `go` finds it in the current build and not in the patched one. `tetragon --help` and `tetra --help` work; the (empty) version string is unchanged from the current build.

Fixes #562854

Disclosure per the automation/AI policy: this change and PR description were prepared with Claude Code (Claude Fable 5.1). I reviewed the diff, the measurements and this text before submitting.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563616
base-commit: c5721529216cea09ca03fab53556e8fd84f0c49a
