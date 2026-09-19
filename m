From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] theme-forge-stellar-burst, theme-forge-stellar-loom, theme-forge-solar-sail, theme-forge-nebular-fusion: init
Date: Sat, 19 Sep 2026 16:20:39 +0000
Message-ID: <564975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564975
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260919162039.sy2791NAvnz73lsjRM_Nvy4a564nPlnowNsD_A9LsA4@z>

Adds three command-line tools and a desktop app from the Theme Forge family as new `pkgs/by-name` packages. The three CLIs are built from source with `buildNpmPackage` (Node 22):

| Package | Version | Commands | Description |
| --- | --- | --- | --- |
| [`theme-forge-stellar-burst`](https://github.com/Knowledge-Forge-AI/theme-forge-stellar-burst) | 0.8.0 | `tfsb`, `tfsb-studio-service` | Declarative SVG compiler, transactional installer and drift checker. Its small native directory-snapshot addon is compiled from C during the build. |
| [`theme-forge-stellar-loom`](https://github.com/Knowledge-Forge-AI/theme-forge-stellar-loom) | 0.6.0 | `tfsl`, `tfsl-batch` | Starlight theme builder |
| [`theme-forge-solar-sail`](https://github.com/Knowledge-Forge-AI/theme-forge-solar-sail) | 0.4.0 | `tfss` | Tailwind v4 / shadcn/ui theme compiler |

Each CLI package has a `passthru.tests.smoke` that runs every installed command against a small fixture. It checks that the output is deterministic and that invalid input is rejected. The Burst test also loads the source-built native addon and runs a `tfsb-studio-service` JSON-RPC session. The Loom test runs its catalog exchange, which checks the installed files against their build-time hashes.

It also adds **theme-forge-nebular-fusion 0.9.0** (`tfnf`), the Tauri 2 desktop workbench that uses these three CLIs. It's built from source with `rustPlatform.buildRustPackage`, `cargo-tauri.hook` and `npmHooks.npmConfigHook`. Its bundled tools come from the three packages above, not from upstream's tarballs: Burst's `tfsb-studio-service` sidecar with its source-built addon, and the Loom and Solar Sail payloads. `postPatch` deletes upstream's `authenticated-inputs/` directory, so none of those tarballs reach the build. Resources are prepared with upstream's `tools/source-prepare-resources.mjs`. The Scene worker is built from the Burst package's source, and WebP export uses nixpkgs' `imagemagick`, whose path is compiled into the app and recorded in its build inputs.

Points for review in that commit:
- **Embedded Node:** the sidecar runtime is the build's `nodejs_22`. Since 0.9.0 upstream measures and records it in `nix-source` builds, so the package no longer patches upstream's Node pin.
- **Bytes kept as built:** the app checks its sidecar runtime and all payload files against digests compiled into the binary, so the package sets `dontStrip`, `dontPatchELF`, `dontPatchShebangs` and `dontWrapGApps`.
- **Prebuilt npm build tools:** the frontend and docs preview use their npm dependencies' prebuilt native bindings (rolldown, esbuild, Pagefind) at build time.

What its `passthru.tests.smoke` checks:
- the packaged sidecar runtime and all 397 payload files still match the app's manifest;
- it starts the sidecar exactly as the app does;
- it runs a protocol 1.2 JSON-RPC initialize/shutdown.

The GUI itself is not exercised by the test. This revision is built on x86_64-linux and aarch64-linux with `sandbox = true` (run 49455301044), and on aarch64-darwin.

The PR also adds `lair001` to `maintainers/maintainer-list.nix`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Both Linux systems were built natively on GitHub-hosted runners with `sandbox = true` ([run 49455301044](https://github.com/Knowledge-Forge-AI/theme-forge-packages/actions/runs/49455301044)). aarch64-darwin was built locally. All four smoke tests pass on all three systems.

## Automation disclosure

This revision was prepared with LLM assistance, recorded in each commit's `Assisted-by:` trailers. I reviewed the changes and the build/test results and take responsibility for the contribution.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564975
base-commit: 63619fc15b8a7f2822e9a8866a49c8fb49100447
