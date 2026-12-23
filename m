From: "yeetologist" <yeetologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ghelper: init at 1.0.103
Date: Wed, 23 Dec 2026 17:14:22 +0000
Message-ID: <606544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606544
X-GitHub-Login: yeetologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223171422.aQ8vyWcpl6VIbnGGVCcXGmAwpVp3zTf65wNwRCQtC38@z>

Packages [G-Helper for Linux](https://github.com/utajum/g-helper-linux) (`v1.0.103`), an ASUS/Lenovo laptop control utility (performance modes, fan curves, battery charge limit, GPU mode switching, keyboard backlight/RGB, screen refresh rate, PipeWire audio DSP helper).

- Builds the .NET 10 Native AOT binary from source via `buildDotnetModule` with `-p:Version=${finalAttrs.version}`
- Builds `ghelper-audio` and `gpu-helper` (with embedded eBPF filter compiled using unwrapped `clang.cc`)
- Uses `pkgs.wlr-randr` instead of the vendored copy and wraps `ryzenadj` on `PATH`
- Installs udev rules (`$out/lib/udev/rules.d/90-ghelper.rules` with Nix store paths), desktop entry, and icon
- Adds `yeetologist` to `maintainers/maintainer-list.nix` and `passthru.updateScript = nix-update-script { };`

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606544
base-commit: cd15221ff7b42bb14f8b445b096d946af382b181
