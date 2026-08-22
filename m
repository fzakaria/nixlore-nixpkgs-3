From: "9bingyin" <9bingyin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] bun: build from source
Date: Sat, 22 Aug 2026 12:53:42 +0000
Message-ID: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390
X-GitHub-Login: 9bingyin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260822125342.DO2I7bVaONXDjG_ZUWLsEkKcFCeFfAyNeZCiT7r4Mnk@z>

Bun 1.4 moves much of Bun's implementation from Zig to Rust, and upstream changed the build process at the same time. The existing nixpkgs package installed Bun's release binary, so I used this update to try building Bun from source instead.

The source build lives in `bun-unwrapped`. It pins the Bun and WebKit revisions, Cargo dependencies, Node modules, and the native source archives used by Bun's build system. An upstream Bun binary is still needed to bootstrap the build, but the final executable is built from source. The `bun` package wraps `bun-unwrapped` with the include and library paths needed by `bun build --compile` on Linux.

This should also address the `pkgsMusl.bun` failure tracked in https://github.com/NixOS/nixpkgs/issues/280716. Under `pkgsMusl`, the package now uses Bun's musl bootstrap and builds the final executable with the musl toolchain instead of trying to adapt a glibc release binary.

This is my first contribution to nixpkgs, so corrections are welcome if I have missed a convention. I use Bun and would be happy to help maintain the package. This PR adds me to its maintainer list.

https://bun.com/blog/bun-v1.4.4

Assisted-by: pi (GPT-5.6 Sol)
Assisted-by: pi (GPT-6.1 Sol)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555390
base-commit: 69f96100e2d4a352d4dfec277609a5280dfbae66
