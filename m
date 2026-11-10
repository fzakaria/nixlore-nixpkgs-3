From: "darrenmeehan" <darrenmeehan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pi-bolt: init at 1.2.1
Date: Tue, 10 Nov 2026 14:24:55 +0000
Message-ID: <586143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586143
X-GitHub-Login: darrenmeehan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110142455.dr6F4EaziPhFzp5rg0QaLktFpCybseLZFymJcAIk6ik@z>

Adds `pi-bolt` 1.2.1, OpenSec's ahead-of-time compiled build of the [pi coding agent](https://github.com/earendil-works/pi). This builds Pi-Bolt from source and compiles it with the released Pi-Bolt AOT engine (Pi 1.5.2).

The engine (`pi-bolt-runtime-*.tar.gz`: patched Bun + WebKit) is released as a signed binary. Building it from source builds WebKit and Bun with LTO, which is not practical in nixpkgs, so `sourceProvenance` lists both `fromSource` and `binaryNativeCode`.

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
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

What was actually run locally (x86_64-linux, `sandbox = true`):

- `nix build .#pi-bolt` — builds, `versionCheckHook` passes.
- `./result/bin/pi-bolt --version` → `1.5.2 (Pi-Bolt 1.2.1, linux-x64-baseline, JIT off)`.
- `passthru.tests.version` and `passthru.tests.aot` — both pass; the AOT test asserts the static heap image is registered rather than falling back to the Bun CLI.
- Evaluation with `--option allow-import-from-derivation false` for x86_64-linux (the mode nixpkgs CI uses).
- Manual smoke test: a `-p` model call succeeded with and without the local extension set.
- `nixfmt` clean; `nix-build ci -A nixpkgs-vet` clean locally.

`nixpkgs-review pr 586143` (local eval) reports **1 package built: `pi-bolt`**, 0 failed, evaluated against the current `master` merge base with import-from-derivation disabled.

## Automation disclosure

Per [automation/AI policy]: the `pi-bolt` commits, this description, and the 1.2.1 bump were produced with LLM-based tooling — **Pi-Bolt (pi coding agent), primary model `deepseek-v4.1-flash-1017`**. The commits carry an `Assisted-by:` trailer.

Output was verified rather than trusted: the package was built and its binaries executed, the AOT `passthru.test` was run, evaluation was repeated with import-from-derivation disabled, `nixpkgs-vet` was run, and CI is green. The version bump itself is the package's own `update.sh` (source hash, three runtime hashes, `npmDepsHash`), which is the same script `nixpkgs-update` calls. The maintainer reviewed the resulting diff and is accountable for it.

## Notes for reviewers

- **Prebuilt runtime.** Upstream ships the AOT engine as signed binaries; the application is compiled from source. `sourceProvenance = [ fromSource binaryNativeCode ]`. The in-tree precedent for a third-party-built Bun-family runtime is `pkgs/by-name/bu/bun`.
- The runtime interpreter is patched **before** the compile; patching the compiled executable afterwards damages its AOT image. Hence `dontStrip`/`dontPatchELF`/`dontAutoPatchelf`, with `autoPatchelf` only on `lib/pi-bolt/native` (the X11 keyboard `.node`, linked to libxcb).
- The build runs a biome-based generated-schema check (`build:unbundled`). The npm deps are installed without lifecycle scripts, so biome's platform binary is unusable; the check is skipped in `postPatch`. The generated files are committed and `tsc` still compiles them.
- `npmDeps = fetchNpmDeps` pins the npm tree by `npmDepsHash` (no import-from-derivation, which nixpkgs CI disallows); `npmRebuildFlags = [ "--ignore-scripts" ]`.
- `JITI_FS_CACHE=true` is enabled for fast extension loading. A stale jiti cache after a Pi-Bolt/extension change can segfault Bun; this is accepted temporarily while an upstream cache-invalidation fix is prepared. Clearing `~/.pi/agent/cache/jiti` or `$TMPDIR/jiti` recovers. The wrapper puts `ripgrep`/`fd` on PATH.
- `--version` prints `1.5.2 (Pi-Bolt 1.2.1, …)`; `versionCheckHook` matches `1.2.1`.
- License: Pi-Bolt/Bun MIT; bundled WebKit LGPL-2.0-or-later and BSD-2-Clause.
- Platforms: upstream publishes assets for all three, but only x86_64-linux has been built, so `meta.platforms` is x86_64-linux only.
- Update script: `passthru.updateScript = ./update.sh`; this is the hook `nixpkgs-update`/r-ryantm uses. No extra registration is needed.

## Maintainer

- [x] I am the maintainer (`darrenmeehan`).

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586143
base-commit: 433df30abc8fac2398709c4174475d165a6e59ea
