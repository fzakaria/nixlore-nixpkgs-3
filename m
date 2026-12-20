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
Message-ID: <20261220012910.TIgSt5qaCqjEStTmaFIx5x31FJKqMCiyrRJCv62B6Lc@z>

readest: 0.12.20 -> 0.12.26

https://github.com/readest/readest/releases/tag/v0.12.26

### CEF bundle and OpenGL

- Keep only `en-US.pak` in Readest’s CEF bundle, as [suggested by @eljamm in #574874](https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375275808). This reduces the CEF locale directory from 49 MiB to 572 KiB.
- Remove `libGL` and the graphics driver directory from the wrapper’s `LD_LIBRARY_PATH` and drop `autoAddDriverRunpath`. `libcef.so` already finds `libGL` through its own RUNPATH, and `libGLX.so` has the driver directory in its RUNPATH. The wrapper still provides `libpulseaudio`.

### [readest: select the app frontend and align Tauri plugins with CEF](https://github.com/NixOS/nixpkgs/commit/57a46d9470313f1afd71bb4cf7a0ff5e9f1ef995)

[pnpm 11.29.1 · #604673](https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7891040292) · [Readest v0.12.26 CEF overrides](https://github.com/readest/readest/blob/v0.12.26/apps/readest-app/src-tauri/.cargo/cef.toml#L1-L14)

| Tauri | Before | After |
| --- | --- | --- |
| Frontend discovery | `apps/readest-app/src-tauri/plugins/tauri-plugin-turso` | `TAURI_FRONTEND_PATH=$PWD` → `apps/readest-app` |
| `@tauri-apps/api` vs. `tauri` | 2.10.1 vs. 2.11.5 | 2.11.1 vs. 2.11.5 |
| `frontendDist` | `../out` | `../out` |

| JavaScript plugin | [pnpm-lock.yaml](https://github.com/readest/readest/blob/v0.12.26/pnpm-lock.yaml) | CEF build ([Cargo.cef.lock](https://github.com/readest/readest/blob/v0.12.26/Cargo.cef.lock)) | `dist-js` comparison |
| --- | --- | --- | --- |
| `@tauri-apps/plugin-http` | 2.6.0 | 2.5.9 | Identical |
| `@tauri-apps/plugin-log` | 2.9.1 | 2.8.0 | Identical |
| `@tauri-apps/plugin-updater` | 2.11.0 | 2.10.1 | No `restartAfterInstall` option (unused by Readest) |

- `fetchPnpmDeps` · pnpm 11.27.0 and 11.29.1 · `sha256-ARXpNjxR9156Cmxg+Gq9IwfurRp2AqAPtIiDYFTMk0o=`
- `x86_64-linux` · pnpm 11.29.1 · `nix build` ✅ · `test result: ok. 217 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out`
- [`nixpkgs-review` · 0da169e3](https://github.com/NixOS/nixpkgs/pull/604890#issuecomment-7878436339)

Assisted-by: Codex (GPT-6) · 57a46d94 · PR tables · Nix, pnpm, Cargo, Node.js, Python, GNU diff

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
