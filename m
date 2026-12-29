From: "martintrojer" <martintrojer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vtmux: init at 3.8a-1
Date: Tue, 29 Dec 2026 08:29:45 +0000
Message-ID: <608843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608843
X-GitHub-Login: martintrojer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229082945.JfTlJiv7C3dsdyQBjYFTWIUznph9FTQWFd6fVBJtQUM@z>

Adds [vtmux](https://github.com/martintrojer/vtmux) (`3.8a-1`), a drop-in tmux 3.8a replacement in Rust on Ghostty's `libghostty-vt`, and adds `martintrojer` to `maintainers/maintainer-list.nix`.

Packaging notes:
- `vtmux` links a patched `libghostty-vt` 1.1.0 statically (41 patches adding tmux-compatible grid/reflow/C-API behaviour and raw page export for live upgrades), so it cannot use an unpatched system `libghostty-vt`. Both official release tarballs (`libghostty-vt-1.1.0.tar.gz` and `libghostty-vt-1.1.0-deps.tar.gz`, SHA-256 verified by `build.rs` and built offline via `zig build --system`) are fetched with `fetchurl`.
- `doCheck = false` because the integration and oracle test suites require a reference `tmux 3.8a` build; `versionCheckHook` verifies `vtmux -V`.
- Installs `bin/vtmux` only (no `bin/tmux` symlink) so it does not conflict with `pkgs.tmux`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608843
base-commit: de89754303fda6afb90678e9bd93cb9053b118e1
