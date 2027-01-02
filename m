From: "luvionis" <luvionis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] basalt-desktop: init at 0.2.0
Date: Sat, 02 Jan 2027 15:24:13 +0000
Message-ID: <610656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610656
X-GitHub-Login: luvionis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `basalt-desktop` 0.2.0, the desktop app, agent, and manager to install, configure, and run the [Basalt](https://basaltllm.com) local inference engine ([upstream repo](https://github.com/jesdga95/basalt-desktop)). Also adds `luvionis` to `maintainers/maintainer-list.nix`.

### Notes
- Upstream `desktop/build.rs` hardcodes `macos-arm64` and `macos-x64` as required bundled Manager targets. `postPatch` updates this to only require the host target so Linux builds succeed from source.
- `preBuild` builds `basalt-manager` and `basalt-agent` from the same source tree, stages them under `desktop/bundle/<target>/`, and generates `manifest.json`.
- On Linux, the package is wrapped in `buildFHSEnv` (with `stdenv.cc.cc.lib`, `/run/opengl-driver/lib`, `uv`, and `ffmpeg-headless`) so the dynamically linked `basalt` engine downloaded at runtime works without `programs.nix-ld`.
- Tested on `x86_64-linux` (NixOS) with `programs.nix-ld` disabled: `basalt doctor` passes and local inference works. `aarch64-darwin` is untested.
- AI assistance (Gemini Helium via web chat) was used while drafting and troubleshooting this package; all changes were reviewed, built, and tested locally.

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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610656
base-commit: ba8d2adb2e998022fcdf6ed47ef0e452204df369
