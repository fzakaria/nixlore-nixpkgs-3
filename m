From: "ROBERT-MCDOWELL" <ROBERT-MCDOWELL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ebook2audiobook: init at 26.11.16
Date: Tue, 17 Nov 2026 03:18:51 +0000
Message-ID: <589294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589294
X-GitHub-Login: ROBERT-MCDOWELL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117031851.slFLA-AjsOnqh1M4oX1FqtIIqYqlqpsqpfNYukdLr2I@z>

Adds [ebook2audiobook](https://github.com/DrewThomasson/ebook2audiobook) 26.11.16: converts eBooks (epub, mobi, azw3, pdf, docx, txt and more) to audiobooks with chapters and metadata, with many TTS engines and voice cloning, from a web GUI or the command line. I co-maintain it upstream.

**How it is packaged.** Upstream installs its runtime at first start: the launcher sets up python with uv, the PyTorch wheels matching the detected GPU (CUDA, ROCm, XPU, Vulkan or CPU) and the TTS engines in `~/ebook2audiobook` (or `$E2A_HOME`). The package builds upstream's own pip bootstrap and runs it in a `buildFHSEnv` holding every host program the launcher needs (calibre, ffmpeg, espeak-ng, tesseract, uv, ...) and the shared libraries of the PyPI wheels, so the launcher never calls a system package manager. `unsloth-desktop` is packaged the same way. These runtime downloads are not part of the package; `longDescription` says so, and that crash reports are on by default (`DO_NOT_TRACK=1` turns them off).

Upstream changes made for this package, released in 26.11.16: the bootstrap copies the app files out of the read-only store with user permissions (so later updates can overwrite them), and the launcher skips writing its own menu entry when `E2A_NO_DESKTOP_ENTRY=1`, since the package ships one.

Linux only: calibre is marked broken on Darwin, and `buildFHSEnv` is Linux-only.

**Tested** on three Fedora 44 x86_64 machines (not NixOS, CPU only): the package builds; `ebook2audiobook --version` works; a headless conversion of upstream's test ebook produced an `.m4b` with chapters. aarch64-linux is not built yet: a second tester will build and test it and I will update this PR. All its dependencies are in the binary cache except calibre, which Hydra builds successfully for aarch64-linux. Not tested: NVIDIA/AMD GPUs, NixOS.

**AI disclosure:** `package.nix` and this description were written with Claude Code (Claude Opus 5.5), which also built the package against nixos-unstable and ran install, update and conversion tests in a Linux container. I reviewed the package and ran the tests above myself. The package commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/589294
base-commit: bf739b22bcdea90da7c80cbff4fbdf1ebb53c26c
