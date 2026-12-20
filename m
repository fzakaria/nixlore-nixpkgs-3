From: "Kasifrasi" <Kasifrasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] readest: 0.12.20 -> 0.12.26
Date: Sun, 20 Dec 2026 01:29:10 +0000
Message-ID: <604890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604890
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220012910.RjrPtYukhSjeOy9b8IyktesHfTSz_9r8k-j1lYNQQks@z>

readest: 0.12.20 -> 0.12.26

https://github.com/readest/readest/releases/tag/v0.12.26

### CEF bundle and OpenGL

- Keep only `en-US.pak` in Readest’s CEF bundle, as [suggested by @eljamm in #574874](https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375275808). This reduces the CEF locale directory from 49 MiB to 572 KiB.
- Remove `libGL` and the graphics driver directory from the wrapper’s `LD_LIBRARY_PATH` and drop `autoAddDriverRunpath`. `libcef.so` already finds `libGL` through its own RUNPATH, and `libGLX.so` has the driver directory in its RUNPATH. The wrapper still provides `libpulseaudio`.

### Tauri and pnpm 11.29.1 ([#604673](https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7891040292))

[Select the app frontend and align Tauri plugins with CEF](https://github.com/NixOS/nixpkgs/commit/57a46d9470313f1afd71bb4cf7a0ff5e9f1ef995) (`http`, `log`, `updater` · [`Cargo.cef.lock`](https://github.com/readest/readest/blob/v0.12.26/Cargo.cef.lock)).

`x86_64-linux` · `nix build` ✅ · 217 tests passed

Assisted-by: Codex (GPT-6) · 57a46d94 and PR summary

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604890
base-commit: 086bdaf7401885c52ed218034ddbbc7621121a27
